prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- ORACLE Application Express (APEX) export file
--
-- You should run the script connected to SQL*Plus as the Oracle user
-- APEX_210200 or as the owner (parsing schema) of the application.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_api.import_begin (
 p_version_yyyy_mm_dd=>'2021.10.15'
,p_release=>'21.2.5'
,p_default_workspace_id=>100000
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'BUSINESSDB'
);
end;
/

begin
  -- replace components
  wwv_flow_api.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/process_type/business_db_apex_is_mobile_check
begin
wwv_flow_api.create_plugin(
 p_id=>wwv_flow_api.id(90825967627183199)
,p_plugin_type=>'PROCESS TYPE'
,p_name=>'BUSINESS.DB.APEX.IS.MOBILE.CHECK'
,p_display_name=>'Is Mobile or Desktop Check'
,p_supported_ui_types=>'DESKTOP:JQM_SMARTPHONE'
,p_supported_component_types=>'APEX_APPLICATION_PAGE_PROC'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function check_device (',
'    p_process in apex_plugin.t_process,',
'    p_plugin  in apex_plugin.t_plugin',
') return apex_plugin.t_process_exec_result as',
'    c_type              constant p_process.attribute_01%type := p_process.attribute_01;',
'    c_mobile_link       constant p_process.attribute_02%type := p_process.attribute_02;',
'    c_dekstop_link      constant p_process.attribute_03%type := p_process.attribute_03;',
'    c_item_name         constant p_process.attribute_04%type := p_process.attribute_04;',
'    c_collection_name   constant p_process.attribute_05%type := p_process.attribute_05;',
'    c_user_agent        constant varchar2(32767)             := sys.owa_util.get_cgi_env(''HTTP_USER_AGENT'');',
'    l_result                     apex_plugin.t_process_exec_result;',
'    l_result_string              varchar2(32767);',
'begin',
'    if regexp_like(c_user_agent, ''Mobi|Android|iPhone|iPad|iPod|Opera Mini|IEMobile'', ''i'') then',
'        l_result_string := ''mobile'';',
'    else',
'        l_result_string := ''desktop'';',
'    end if;',
'    --',
'    case c_type',
'        when ''link'' then',
'            apex_util.redirect_url (p_url => case when l_result_string = ''mobile'' then apex_util.prepare_url(c_mobile_link) else apex_util.prepare_url(c_dekstop_link) end);',
'        when ''item'' then',
'            apex_util.set_session_state(p_name  => c_item_name, p_value => l_result_string);',
'        when ''collection'' then',
'            apex_collection.create_or_truncate_collection(p_collection_name => c_collection_name);',
'            apex_collection.add_member(p_collection_name => c_collection_name, p_c001 => l_result_string);',
'    end case;',
'',
'    return l_result;',
'end;'))
,p_api_version=>2
,p_execution_function=>'check_device'
,p_substitute_attributes=>true
,p_subscribe_plugin_settings=>true
,p_help_text=>'This Process Plug-in Type is used to detect if a client is a mobile device or a desktop computer.'
,p_version_identifier=>'26.06.08'
,p_about_url=>'https://business-db.com'
,p_plugin_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'MIT License',
'',
'Copyright (c) 2026 businessdb',
'',
'Permission is hereby granted, free of charge, to any person obtaining a copy',
'of this software and associated documentation files (the "Software"), to deal',
'in the Software without restriction, including without limitation the rights',
'to use, copy, modify, merge, publish, distribute, sublicense, and/or sell',
'copies of the Software, and to permit persons to whom the Software is',
'furnished to do so, subject to the following conditions:',
'',
'The above copyright notice and this permission notice shall be included in all',
'copies or substantial portions of the Software.',
'',
'THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR',
'IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,',
'FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE',
'AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER',
'LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,',
'OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE',
'SOFTWARE.'))
);
wwv_flow_api.create_plugin_attribute(
 p_id=>wwv_flow_api.id(90826497106185323)
,p_plugin_id=>wwv_flow_api.id(90825967627183199)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_prompt=>'Execute after Detection'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'link'
,p_supported_ui_types=>'DESKTOP:JQM_SMARTPHONE'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_help_text=>'Defines what should be executed after determining whether the client is using a mobile device or a desktop computer.'
);
wwv_flow_api.create_plugin_attr_value(
 p_id=>wwv_flow_api.id(90826743628186479)
,p_plugin_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_display_sequence=>10
,p_display_value=>'Link'
,p_return_value=>'link'
,p_help_text=>'Redirect to one of two URLs depending on whether the client is a mobile device or a desktop computer.'
);
wwv_flow_api.create_plugin_attr_value(
 p_id=>wwv_flow_api.id(90827173153187504)
,p_plugin_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_display_sequence=>20
,p_display_value=>'Store Result on Item'
,p_return_value=>'item'
,p_help_text=>'Store the values "mobile" or "desktop" in an APEX item.'
);
wwv_flow_api.create_plugin_attr_value(
 p_id=>wwv_flow_api.id(90827525435188759)
,p_plugin_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_display_sequence=>30
,p_display_value=>'Store Result in APEX_COLLECTION'
,p_return_value=>'collection'
,p_help_text=>'Store the values "mobile" or "desktop" in an APEX Collection.'
);
wwv_flow_api.create_plugin_attribute(
 p_id=>wwv_flow_api.id(90828180730192526)
,p_plugin_id=>wwv_flow_api.id(90825967627183199)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_prompt=>'Mobile URL'
,p_attribute_type=>'LINK'
,p_is_required=>true
,p_supported_ui_types=>'DESKTOP:JQM_SMARTPHONE'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'link'
,p_help_text=>'Specify a URL to be used if a mobile device is detected.'
);
wwv_flow_api.create_plugin_attribute(
 p_id=>wwv_flow_api.id(90828458062195461)
,p_plugin_id=>wwv_flow_api.id(90825967627183199)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_prompt=>'Desktop URL'
,p_attribute_type=>'LINK'
,p_is_required=>true
,p_supported_ui_types=>'DESKTOP:JQM_SMARTPHONE'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'link'
,p_help_text=>'Specify a URL to be used if a desktop computer is detected.'
);
wwv_flow_api.create_plugin_attribute(
 p_id=>wwv_flow_api.id(90828755338197886)
,p_plugin_id=>wwv_flow_api.id(90825967627183199)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_prompt=>'Item'
,p_attribute_type=>'PAGE ITEM'
,p_is_required=>true
,p_supported_ui_types=>'DESKTOP:JQM_SMARTPHONE'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'item'
,p_help_text=>'Define the Name of an APEX Item that is used to store the value "mobile" in an APEX item when a mobile device is detected, or "desktop" when a desktop computer is detected.'
);
wwv_flow_api.create_plugin_attribute(
 p_id=>wwv_flow_api.id(90829032375200725)
,p_plugin_id=>wwv_flow_api.id(90825967627183199)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_prompt=>'Collection Name'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_default_value=>'CLIENT_DEVICE_TYPE'
,p_supported_ui_types=>'DESKTOP:JQM_SMARTPHONE'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_api.id(90826497106185323)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'collection'
,p_help_text=>'Define the APEX Collection Name that is used to store the value "mobile" in an APEX item when a mobile device is detected, or "desktop" when a desktop computer is detected.'
);
end;
/
prompt --application/end_environment
begin
wwv_flow_api.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false));
commit;
end;
/
set verify on feedback on define on
prompt  ...done
