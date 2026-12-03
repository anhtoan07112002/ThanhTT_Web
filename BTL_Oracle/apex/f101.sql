prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.0'
,p_default_workspace_id=>5108792046521596
,p_default_application_id=>101
,p_default_id_offset=>0
,p_default_owner=>'THUVIEN'
);
end;
/

prompt APPLICATION 101 - Quản lý Thư viện
--
-- Application Export:
--   Application:     101
--   Name:            Quản lý Thư viện
--   Exported By:     THUVIEN
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     32
--       Items:                   73
--       Validations:              1
--       Processes:               33
--       Regions:                 72
--       Buttons:                 54
--       Dynamic Actions:         13
--     Shared Components:
--       Logic:
--         App Settings:           1
--         Build Options:          4
--       Navigation:
--         Lists:                  5
--         Breadcrumbs:            1
--           Entries:              9
--       Security:
--         Authentication:         1
--         Authorization:          3
--         ACL Roles:              3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   9
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Excluded
--   Version:         26.2.0
--   Instance ID:     2800151331465621
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'THUVIEN')
,p_name=>nvl(wwv_flow_application_install.get_application_name,unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n'))
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'THU-VIEN')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'9AB5F4082833C790B07350C33449E10DD9EEAC5556F12C5F6C4A6AE0D1F7397E'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(5143831899553901)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n')
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_security_scheme=>wwv_flow_imp.id(5150221195554007)
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n')
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461377230536
,p_version_scn=>'3250865'
,p_print_server_type=>'NATIVE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(5144727828553908)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(5145542770553972)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5139708449553892)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5142756414553896)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5140099022553893)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5140355903553893)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5142478333553895)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5141874096553895)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5143025657553896)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5143362424553896)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5141559652553895)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5139499691553882)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5142186727553895)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5140623523553894)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5141288624553894)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(5140958087553894)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
);
end;
/
prompt --application/shared_components/navigation/lists/access_control
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5492318637554748)
,p_name=>'Access Control'
,p_static_id=>'access-control'
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_version_scn=>'SH256:2nBPsvmvFJg5f1d7LwnGEEpfhgWMDPEN1q_L4jF6D6g'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5493350758554749)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Access Control'
,p_static_id=>'access-control'
,p_list_item_link_target=>'f?p=&APP_ID.:10020:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-key'
,p_list_text_01=>'Change access control settings and disable access control'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5492847104554749)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Users'
,p_static_id=>'users'
,p_list_item_link_target=>'f?p=&APP_ID.:10021:&APP_SESSION.::&DEBUG.:RP::'
,p_list_item_icon=>'fa-users'
,p_list_text_01=>'Set level of access for authenticated users of this application'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/activity_reports
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5489023522554746)
,p_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_version_scn=>'SH256:0_w0UN-ALvh1JCSIuah26RJZ4Z7bN-tVcaF3pLTdcAs'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5490506584554747)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:10012::'
,p_list_item_icon=>'fa-exclamation'
,p_list_text_01=>'Report of errors logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5492009967554748)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Automations Log'
,p_static_id=>'automations-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10015:&APP_SESSION.::&DEBUG.:RR,10015::'
,p_list_item_icon=>'fa-gears'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from apex_appl_automations a, apex_automation_log l',
'where a.automation_id = l.automation_id',
'and l.application_id = :APP_ID'))
,p_list_text_01=>'Report of automation executions and messages logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5489577490554747)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-area-chart'
,p_list_text_01=>'View application activity metrics'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5491014874554747)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Performance'
,p_static_id=>'page-performance'
,p_list_item_link_target=>'f?p=&APP_ID.:10013:&APP_SESSION.::&DEBUG.:10013::'
,p_list_item_icon=>'fa-file-chart'
,p_list_text_01=>'Report of activity and performance by application page'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5491562091554748)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Page Views'
,p_static_id=>'page-views'
,p_list_item_link_target=>'f?p=&APP_ID.:10014:&APP_SESSION.::&DEBUG.:RR,10014::'
,p_list_item_icon=>'fa-file-search'
,p_list_text_01=>'Report of each page view by user including date of access and elapsed time'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5490008580554747)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Top Users'
,p_static_id=>'top-users'
,p_list_item_link_target=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:10011::'
,p_list_item_icon=>'fa-user-chart'
,p_list_text_01=>'Report of page views aggregated by user'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5145542770553972)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:Sf1ES6I2xbR9w1vvqiR1yIGh0iKn2g_m_BBXzyBjzeI'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5484307304554738)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'About'
,p_static_id=>'about'
,p_list_item_icon=>'fa-question-circle-o'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(5148734207553998)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5485992432554742)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'About Page'
,p_static_id=>'about-page'
,p_list_item_link_target=>'f?p=&APP_ID.:10030:&APP_SESSION.::&DEBUG.:10030::'
,p_list_item_icon=>'fa-info-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(5484307304554738)
,p_required_patch=>wwv_flow_imp.id(5148734207553998)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5486226428554743)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5485444444554742)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_parent_list_item_id=>wwv_flow_imp.id(5484307304554738)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5486863906554744)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'---'
,p_static_id=>'list_item-2'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(5486226428554743)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5484965865554741)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Page Help'
,p_static_id=>'page-help'
,p_list_item_link_target=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.::P10031_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-question-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(5484307304554738)
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(5148734207553998)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5487375592554744)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(5486226428554743)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5144727828553908)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:i6gJB-FksTbcw0COjogvuXmnld2P4tS99wSZL-NTdNs'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5487899428554745)
,p_list_item_display_sequence=>10000
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(5150183230554007)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5274823751554411)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>unistr('Chi ti\1EBFt phi\1EBFu m\01B0\1EE3n')
,p_static_id=>unistr('chi-ti\1EBFt-phi\1EBFu-m\01B0\1EE3n')
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5163685595554080)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5232123695554344)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>unistr('Ng\01B0\1EDDi d\00F9ng')
,p_static_id=>unistr('ng\01B0\1EDDi-d\00F9ng')
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5216942156554321)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>unistr('Nh\00E0 xu\1EA5t b\1EA3n')
,p_static_id=>unistr('nh\00E0-xu\1EA5t-b\1EA3n')
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5252788401554375)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>unistr('Phi\1EBFu m\01B0\1EE3n')
,p_static_id=>unistr('phi\1EBFu-m\01B0\1EE3n')
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5165173004554086)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('S\00E1ch')
,p_static_id=>unistr('s\00E1ch')
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5188781862554272)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('Th\1EC3 lo\1EA1i')
,p_static_id=>unistr('th\1EC3-lo\1EA1i')
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5201706517554298)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('T\00E1c gi\1EA3')
,p_static_id=>unistr('t\00E1c-gi\1EA3')
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/page_navigation
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(5363340016554489)
,p_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_version_scn=>'SH256:CuIjq8WtcpD-kT4mRwXm0CTS0pBucszU6ZyAUJH-WR0'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5366860244554492)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>unistr('Chi ti\1EBFt phi\1EBFu m\01B0\1EE3n')
,p_static_id=>unistr('chi-ti\1EBFt-phi\1EBFu-m\01B0\1EE3n')
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5365832001554491)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>unistr('Ng\01B0\1EDDi d\00F9ng')
,p_static_id=>unistr('ng\01B0\1EDDi-d\00F9ng')
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5365310732554491)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>unistr('Nh\00E0 xu\1EA5t b\1EA3n')
,p_static_id=>unistr('nh\00E0-xu\1EA5t-b\1EA3n')
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5366339013554491)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>unistr('Phi\1EBFu m\01B0\1EE3n')
,p_static_id=>unistr('phi\1EBFu-m\01B0\1EE3n')
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5363879008554490)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('S\00E1ch')
,p_static_id=>unistr('s\00E1ch')
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5364331809554490)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('Th\1EC3 lo\1EA1i')
,p_static_id=>unistr('th\1EC3-lo\1EA1i')
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(5364878262554490)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('T\00E1c gi\1EA3')
,p_static_id=>unistr('t\00E1c-gi\1EA3')
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B8000000017352474200AECE1CE90000154E49444154785EED9D09705CC599C7FF3DA766343A2DC99664CBB241323EC0F8940F116C2CC9C7824D2AC515B0106C02A46A2B';
wwv_flow_imp.g_varchar2_table(2) := 'BBB55776B3C41A9314A16A6BB7422A955D2802425E0236458032D846F2055896E5FB904FB0255B58D639238D8E19CDF17AD34F1A2159D7E8BD3787FCFA55514569DED7FDF5BF7FFEBAFBBDEEEF11F08B2B20430122C3969B7205C001E210C8528003244B';
wwv_flow_imp.g_varchar2_table(3) := '3E6ECC01E20CC8528003244B3E6ECC01E20CC8528003244B3E6ECC01E20CC8528003244B3E6ECC01E20CC8528003244B3E6ECC01E20CC8528003244B3E6E1C9100FD7ED77AA3CD64D1A327D600A3CF40BD3E834EA3D183F874AAE832AAF57A05C143745A';
wwv_flow_imp.g_varchar2_table(4) := '377AB46E181DEE4467A7E7E71B76F7445AFBC30A10A5205BCB8A6611AD90034A7240B11404F701D0479A5011E28F07146729A15584E028F569AA8A0B4A2E13021A2EFF420AD0AB5F3D97EC7609CB019A0382A504640980B87035FE0EA9B79D821E232055';
wwv_flow_imp.g_varchar2_table(5) := '10842A4A0D15D6757FB285AA6D210388459B57F6166EA414FF4A085911AA06AAAA1E8A0AAAA1AF15AF29FD3C545129E800BD71FC057D83DD594441FE998064ABAA43C3D6587A1984FCE7947863E98B8BDFF404D38DA002F49B7D85E93E1FF914048B82D9';
wwv_flow_imp.g_varchar2_table(6) := '085EF6F00A50D0E306A376C32F7FF04E73B0340A1A40D6BD4FCF21545B0690F46039CFCB0D4881AB448B4D5B1E7AF77C40778FF3A6A000545CBE395703CD677C823CCEDE08DEEDED840A9BB6146CFB52E92A140788451E08BA6384C0ACB4B3BC3CE90AFC';
wwv_flow_imp.g_varchar2_table(7) := '75F1D2ADD161A9D291485180ACC75F30C3DE738C0073A437955B064D018AF334D1B8D4BAF8CD6EA5EA5014A0AD65852520E459A59CE3E50441014ADF2D2E282D52AA64C500B2966D2E2244F38E528EF17282A700A5C273D6826D254AD4A00840FF7DF831';
wwv_flow_imp.g_varchar2_table(8) := '5347A7E926084950C2295E467015A01436241AA7293194290290B56CF34B8468FE27B8CDE6A52BA900A5C2CFAC05DBFE576E99B201EA7B45711120B3E43AC3ED43A900BDB825AF74AEDC571EB201B2EE2D5A4728DD1DCAA6F3BA94518012B2DE9A57B247';
wwv_flow_imp.g_varchar2_table(9) := '4E69B201DA5A5EB807206BE538C16DC3A500FDA238BF749D9CDA6501643D5014050FED22041A394E70DBF028402984584BB7E51F577CE894EA813C80CA8B5611D003522BE776E1578082ACB6E6971C94EA892C808ACB37FF9B069ADF4AAD9CDB855F0101';
wwv_flow_imp.g_varchar2_table(10) := 'C2BF6FCDDFF69A544F6401B4B5BCF013806C925A39B78B0405E8A7C5F9A58F4AF54432407DCBF766804C925A39B78B08051A8BF3DF9D22D513C90059773D1D4BF4BA76A91573BBC851C02C08967F59BBAD4B8A47D2012A7B3E8D10DF4D2995729BC85280';
wwv_flow_imp.g_varchar2_table(11) := '526DBAB5E0ED7A295E4907E8405126F1D21A2995729BC85240ABF164BEBCE6CFD7A5782519A05F97156509845E915229B7892C05349464FFAAA0E41B295E4906E895FDCFCEA53E544BA994DB4496025420B3AD6B4B2E49F14A3240D67DCF2C2482F68494';
wwv_flow_imp.g_varchar2_table(12) := '4AB94D642940B4982775ABAB64805EF962730ED5688E449614DC1B290A10D0855BF24B4F49B39562F5571BEBBE675610415B21D19C9BF529E0F5F8D0D1EA04D100F12996B0E8420461D996B5DBAAA4542E390259CB8B9611D04A2995721BC0E715D0D1DA';
wwv_flow_imp.g_varchar2_table(13) := '8D6E470FFCA9118C663D12D3634088E46E91242D076804D9DC4E0F5CDD1E78DD3EF83C3E78DD0258DFE80CDAFEFFF4461D58C785EAF2F90474B63AD1D5E612AB341A8CC89A310B8D2D0D686E6D8229C68084D49850B923D6C3011A20B7205074B7BBC40E';
wwv_flow_imp.g_varchar2_table(14) := 'F27984FE5FB45A1DE22CF110A800A7AB1B3DEEDE0E6497C1A4435C4A34184CC1BA04068EBD171C2A00C62823B2A7DF83A993A7434BB4A86DB88AEACB67111D1F25FA12CA8B03D4A77687CD894E9B1354A0301AA2303DF52E4C4D9E8E94F854C444C70FEA';
wwv_flow_imp.g_varchar2_table(15) := '931EB713B50DDFA0A6FE0AEA1A7B9FA199628D884D3643AB557E7B53C3551B041F85C9644656E62C64A4640EF2676FD56EB85C2E4C9E9900AD4EF9FA4703920304A0ABDD85F6C6DED739C90953B0E9811F073C9768696F40C5997D68B23780680812D362';
wwv_flow_imp.g_varchar2_table(16) := '141FD6EAAFB422C6128B0717AD19D297371A6B70F6D26998E38D619948738000504AD16977A1D3D62D0E1189714978F0FE0224C5A7063C1A9CBD7A1455D55F8BF7B3C96C54B42160DBB16E640025C42760E5FC55436E0D67F4E173A0DBBA83AD6E1CCD5D';
wwv_flow_imp.g_varchar2_table(17) := '7076B8C55FEE9A760F96CD5905735460F38A267B3D76557E048FC7AD2844230154D77C1D672E9C0C5BF4E1008DF04F9FADC0DA1ABBC415985EA7C782EC1CCCCFCA192B5088BFD7B7DEC0E7151F8AFF9F92190F9D5E1B90DD68378D04D0FE635FA0DBD98D';
wwv_flow_imp.g_varchar2_table(18) := 'C933423FF7F1FBCB87B0517A8ECD8D1CCD6C58A3888D8EC3CAFBD6606ACA8C3181385F731287CF1E40548C01890A2CAB19403A9D0EF171DF1FDEF5F9BCB0B7D9C31A7D78041A1305802DA11DECA15D5B6F96DC8C2933B0F2DE35B09847CFEFF9C957EFA1';
wwv_flow_imp.g_varchar2_table(19) := 'D9DED01B850CD2A350EB4D077ABA86CF34A7D56B90342D2EE42BAF81B2F108140044EC164F8F571CD63C2E2FA28C266C7AE029C4468F7C9CBFB6E10ACAAB76C232C984D849D2D21DF9E131987598941E1BF0CA30C02629721B07689C323A5ABAD0697361';
wwv_flow_imp.g_varchar2_table(20) := 'F6CCFB907B6FFEA8D6EFEEFE037CD423CE51C67B4D0478543984F5387B8703A349DA2B08369CB1D7090BEFC9C1A259B9A372517EEC13D4D65F1DF703BE7E784C3A24A6C742A309EDFBADF1C0AEBA08D474BD0DDE1E1F8CD17AC425478F6B7EC296F98DD7';
wwv_flow_imp.g_varchar2_table(21) := 'ECD069757822EF27632EEF4F5CAEC0C94B4730696A6CC00F1727123CAA8C40B7BE6D151F16FAAFE88428C4249AA009E01584FD5687F88C68C99C95B83F6B597F19758DD7E0E86EC3DC190B07FDE3BD78FD340E9DDE87F829D130C7468DF90FDB56DF0157';
wwv_flow_imp.g_varchar2_table(22) := 'A75B7CBF16E99147B5CB78B6248E8B89C7BC190B70E2F211B87A9CD068096292CC888E1BB993D9B3A1963A0762A263F164DE4F07C1F0CE67AFC3EBF3C2628EC59AC57F83948434F1F7EB8DDFA2ECC8A7014DA427223CAA8C400C204B740C9ECA7B011EAF';
wwv_flow_imp.g_varchar2_table(23) := '1B272F1F4675CD69083E9F389CC54D8E1E767ED47CA30D1E970FEB97FF105353660E02E866732D2ACEED437B471BEECF5E8225B37F20FECEFEBEEBF04763BE259FA8F0A81220F666DBA833E199753FEB87A0B3BB1D95E70FA2B6FE5BF16F511683F866DD';
wwv_flow_imp.g_varchar2_table(24) := 'FF14996DDC6A6BE8C4B429995897F3A37EBBB60E1BDA3A5B91999A25FEED566B1D52274DEBFF3D1080FCF0E8A374E25C299227CCC38DC1AA9D4417AEFF3B7143D6C0ABD17E1387CFED478BBD49FC339B1FB197A26D8D9DA03EE0F135CF2366C003C4CF2B';
wwv_flow_imp.g_varchar2_table(25) := '77A0BEA90E931353913B3F1F89B1C983CA6B6EABC7275FBE0F739C11F193876E39B5DDEA80ABC38D890A8F2A2390BDA1134E470FF2163F8C19E9C367D6FBA6EE3C8E5E3C846E67673F102BEE5B3D6492DCDE694365F501D435D68ADB401EFDC1D3830012';
wwv_flow_imp.g_varchar2_table(26) := '041FFEB4F377D04769919C31784FD1448F3CAA9D44BBBADCB0DDECC0CCA9D958B3E8915157466C15C5F6DBDC957E0FEE4E9FDD7FAFDBE342CDAD2B9895C1BE6FD73BD731EA8DC36EFFD8B1FF6DB477D8919411074354EFAEC53B21F2A81620D6F0C61ABB';
wwv_flow_imp.g_varchar2_table(27) := 'B8C3EFA9FC17101D35FED30C272E1FC2C94B55E2AA8B45A6E993EF1E11C40BB5275171E6407F14BA93E051E510C61AEDDF8138735A16D62CDC386A141AEE47B7A7075517BEC4A5DA7300017EBAF19F462DC33F5762AB3C718BC8049D30F349F40005FC4F';
wwv_flow_imp.g_varchar2_table(28) := 'A41F5AB20177A57D3F3C8D87267B472BDAC555D8E8DFC2EB7276E0E3AFDF83D3D905F6063D797AFC845B6D8DA48BEA56617E21D8DBF5E6EBEDE286B187731F43525CE0DB57C70399FF5E36E1DE59B15D3CD5113FC50273ECE015A0943223C146B50031F1';
wwv_flow_imp.g_varchar2_table(29) := 'D95119B6618C41B436E751A4266504B54FD873A39D87DE87CBEDBA63205235408C16769CA7A3A5F70B468BE7ACC082ACE54185880D7B9F1DFAE08E8148F5000D8C44ECFF136393B06CEE2AA4A74C0F1A48224415DBC5F770137D38E300F561C2F609B537';
wwv_flow_imp.g_varchar2_table(30) := '75895B3DD865D047616A4A8678C4C7648816B76E988D66988C16449BE41F1FB6395AF0F9E11D131E220ED06D71C6D9D123262D18691FB2FFF6B494699891968DACF439D0EBA49D01B3399AF159C50EF1A8F4448D441CA011062AB699DEEDF28A9BEABD9E';
wwv_flow_imp.g_varchar2_table(31) := 'DEA406EC8A3699D1E5FCFEAB8FEC18F4C259CB306FA6B4AF930F842821D50253CCC45A9D7180C698E9B0840BADDFB58B5B3926274DC692B92BE011BCB03B5AD0646B44DDADEBF0797DE2BBB075CB7E8828C3F837D04F64883840A300D40B8F433C89919C';
wwv_flow_imp.g_varchar2_table(32) := '9482C5739689D930065E5DAE2E1C3F7F041D9D0EF1D5C686E53F429C2571DC13709BA3093B2B76C0EDEEC1448A441CA09186B000E0F19BFAA80F17AE9DC5F5EF6AC5233F0FAF7C020931E34FC2DFDADE809D151F8A47A3270A441CA061006291C776D301';
wwv_flow_imp.g_varchar2_table(33) := 'B773E4C8331C77B50DD7507DF98CAA20E200DD464220F05000176ACE22217612D226A50F2AE146532DCE5E3C2542B431F74949C3D9448A441CA001DDCFD2BCB0390F8B3C4989C958326FF990390F83E7F8854A343637605A5A06E6670D5D7DD5DEBA8AEA';
wwv_flow_imp.g_varchar2_table(34) := '2B67618A32E391954F4882A8A5AD019FB1E1CC1BD9C31907A80F20111E366C757B91949084C5F35640A7193C6166F054551F424B6B3392262563C9DCA180797C1E1C3D7708F6F636B164391089E9620E7F14D1107180FA124C8D179E9C79B96C2BD0A06B';
wwv_flow_imp.g_varchar2_table(35) := '203C2C3387B89FBAA1F38E8648F50049893CC3C1E315BCA83AFBB5187906A675F19FE8901B89D870C652BA44DAEA4CD5003178D8FEE89E6ECF88C3165BA21F3B5F290E5B297D0F126F8F3C0C9EA3E72A606BB30D9B13A8DBE1425B4397AC48D4D05A875D';
wwv_flow_imp.g_varchar2_table(36) := '957F893888540D109B30337812E313B1F4DEDC21731E064FD5B9C3B0D95B4681C727CE7944782C0631C9E670D79D0A916A01F21FABE9856725749AC1799E0385E778F561B4D85B4685C70F94D210299DCC73DC8FCFD59A685C697858B67A76AA34908B25';
wwv_flow_imp.g_varchar2_table(37) := '0B67DB46D89CE8D1077E3C66A6B3E1CAAC6FB9813D473E864FF08A19CAFCC78502A95FE97B541781FC1936468A3CE27CA6BA521CB62627A78AEFBF6E9FF388F3A273BD9187A58961D9C3C673F9B7D29A4D166CCA7D521244754DD7B0A7F2E3DE4DFA1971';
wwv_flow_imp.g_varchar2_table(38) := '016517198F8F81DEAB2A80FC2B2296AC32E7BE5CE86F1BB67A27C36C3E6347EAE4342CBA6768665606CFF10B47D0DCD224091E7FC7F821629BD336E63E2109A2E3170FE1D4952AF11CBF25C114689F2B7A9F6A0062C9A19A6ADBA0215AAC5A9A079361B0';
wwv_flow_imp.g_varchar2_table(39) := 'E0E232FC5C05EC6D3631F22C99F37DFE9F812F4DFDF02891B73050882E5C3F8D93972AC59C8CAB17AEEF3F9FCFCEA795EEFE23F4260D92A68E9EF453516A0614A61A80FC9D352F7B3E325307A76761FB7B8EF5459E292969583C7BF89CD047CF1F46534B';
wwv_flow_imp.g_varchar2_table(40) := 'A3986D4CA94F2BF937F55BCC31E26B8FDBB3BFB2470DDBF6FCB1FF032FF3B39662E99C07FABBF0C303EFA0CD61C394BB13C372D64C3500F9E73EAB96E4C3621E7C9CF99BBA8BB87CED12D253A76241F69221FF58D92B8C13E72BD1D0D2002522CFED15F8';
wwv_flow_imp.g_varchar2_table(41) := 'F32E8E349C7DFAD57BE2B738D8B57AF18641E7F4B7EF7B0B8ECE76A4658F7FFB881251493500B5D4B58B2F49D7E76E1AF2451DB629EC66D3756467CC1956D363178EA0B1F95650E0F157E88768B848C486AA6FEB2F22CE9C80F4E4EF4F8B38BAECD8BEF7';
wwv_flow_imp.g_varchar2_table(42) := '6DE88C5AA44C1F9CFD4309380229433500B11C3FDDED3D182E028D26147B0ACD3EE8168ABC856C79CF96F96C75C696F8639DFED85DF911BE6BAA45CC24136224E6A20E0492D1EE510D40FEE72F8BE6E62035A93787E15817CBC051DF581F1278FCBEB437';
wwv_flow_imp.g_varchar2_table(43) := '77A1CBEE12B7C73EB2F2F1115767FE0CB0EC13532933E283F29DB2B1F461BFAB0620F6B9C8A61ABB380CAC58F0E098134E3F3CE1C8A4E18F447ABD01AB16AE47E694EFD3C75CABBF84F335A7D1D07253ECDF701F07520D404C6C7F144A4BCAC0FC590B86';
wwv_flow_imp.g_varchar2_table(44) := 'FDC6045BCE9FB97212B71A6F86350D0B7B66C540F27F4131DA644147B743DC2FEDBFC2F9FCC7EF83AA00628D6EBEC18EE87861898AC5EC9973111313075394092E77373A9D1DA8BE72065DDD5D211DB6461A2AD8B32BF6F881F9CBB289B0FCD6ECC933DB';
wwv_flow_imp.g_varchar2_table(45) := '67C4F2372AF129A94086293E071AA080F875429650C1E6ECFF64F64081D837D8D984345C4F76E57668A8ED551781FC027B3D3E712B073B0BCFB286B1A5B0DEA885D16C08EBE793420D80DCFAC203D0BE671612417B42AEF3DC3EFC0A10D0855BF24B4F49';
wwv_flow_imp.g_varchar2_table(46) := 'F144F227645ED9FFEC5CEA43B5944AB94D642940B498B7E5A177CF4BF14A3240BF2E2BCA1208BD22A5526E13590A6828C9FE5541C93752BC920C90F5405126F1D21A2995729BC85240ABF164BEBCE6CFD7A578251DA0B2E7D308F1F53E09E3D784568052';
wwv_flow_imp.g_varchar2_table(47) := '6DBAB5E0ED7A298D900CD0AB5F3D97ECE9117A3F48C1AF09AD00D5B993ADABDF6F91D208C90059773D1D4BF4BA762995729BC852807ABC71D60DEF39A4782519A01D3B1ED35E4830771260ECCFF849F18CDB8444010AB8E6D8BB2D8F3FFE616F62C9715E';
wwv_flow_imp.g_varchar2_table(48) := '920162F56C2D2B3C08421E1C679DFCF6485280D22F8B0B4A574975491E40E5855680144BAD9CDB458202746B717EA955AA27B200B29617AD22A007A456CEEDC2AF0005596DCD2F3928D51379001D288A8297DAF93C48AAFCE1B563F31FE848827575894B';
wwv_flow_imp.g_varchar2_table(49) := 'AA27B20012E741E5851F00E409A90E70BB702A40B717E7973E29C703D90059CB8B9611D04A394E70DBF0284041965BF34B8EC8A95D36407DABB1232064F8835872BCE3B6C15380D2AAE282D2A1272FC759A3220059F7163D49287D7F9C75F3DBC3A80025';
wwv_flow_imp.g_varchar2_table(50) := 'E4296B5EC907725D5006A003AB74F064D41042A6CA7588DB8742017A93EA6E645A571FF4CAAD4D1180FA26D39B00F2895C87B87D081410848DC56BB7ED54A226C500EA9B0BFD0E84FCBD128EF13282A400A5AF171794FE8352A52B0AD01BC75FD037D87B';
wwv_flow_imp.g_varchar2_table(51) := '2A000C3D9CAE94C7BC1CC90A50E0606A82B1E0C5C56F7A2417729BA1A200B1B2D9463378E9290284E7A0B752CADC79E534EA887BFE7FE4BDDFA864D314078839F74A79E1028192BF10824C259DE5654955805E275A61D39687FEEF8CD41246B20B0A40AC';
wwv_flow_imp.g_varchar2_table(52) := 'B257F7164E72537C4040F294769A9717B80294D2FD060D1EFF655E696BE05681DF193480980B7D7B86FE408097027789DFA9980214FF35BBADFB1752F7FA04E2475001F23B602DDBFC12405E278448FB3069202DE1F70C50803A41F05C715EE9F660CB12';
wwv_flow_imp.g_varchar2_table(53) := '128058237EB3AF30DDEB237F4B809F80605AB01BA6C6F229A5DF1182B7B41ABCF5F29AD2901C78081940FE0E65C3DAC578D34610BC08A0002021F7E18E828B521F407681E08DD9F6EE3DC11CAE86D32DAC9DF75AF963712E8D793EF1D105001680908514';
wwv_flow_imp.g_varchar2_table(54) := '743601199C72FE8EEA71E98DA1A05E02729102A700E19486E294D1AC3FF98BDCB73BA4972ACF32AC008DE4FAEF77AD37DA4C163D7A620D30FA0CD4EB33E8341A3D884F1D6051ADD72B081EA2D3BAD1A375C3E870273A3B3D3FDFB0BB475E772B6F1D9100';
wwv_flow_imp.g_varchar2_table(55) := '29DF4C5E62B014E000054B599594CB0152494707AB991CA06029AB927239402AE9E860359303142C6555522E0748251D1DAC66728082A5AC4ACAE500A9A4A383D54C0E50B0945549B91C20957474B09AC9010A96B22A299703A4928E0E56333940C15256';
wwv_flow_imp.g_varchar2_table(56) := '25E5FE3FBC084D27684609D30000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5147273876553995)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C07000000017352474200AECE1CE90000181A49444154785EED5D0973535796FEAC5DB256EF0B7801E3851D9C981D121268684826159290544D9AEE9ED454CD4C57CD6FC8';
wwv_flow_imp.g_varchar2_table(2) := '0F98AAA9A999EA9A9ACE74CF24BDA73BDDA4D359489AA509010C0961B731061BEFAB2CDBB22D6F33E709C9B2244BEF09C9B6EE3BB7CA95209DFBF4CE77CE77D773CFCD78FBD48959706104548A40061340A59667B525049800EC08AA468009A06AF3B3F2';
wwv_flow_imp.g_varchar2_table(3) := '4C00F6015523C00450B5F959792600FB80AA116002A8DAFCAC3C13807D40D5083001546D7E569E09C03EA06A049800AA363F2BCF04601F5035024C00559B9F956702B00FA81A012680AACDCFCA3301D807548D001340D5E667E59900EC03AA468009A06A';
wwv_flow_imp.g_varchar2_table(4) := 'F3B3F24C00F6015523C00450B5F959792600FB80AA116002A8DAFCAC3C13807D40D5083001546D7E569E09C03EA06A049800AA363F2BCF04601F5035024C00559B9F956702B00FA81A012680AACDCFCA3301D807548D001340D5E667E59900EC03AA4680';
wwv_flow_imp.g_varchar2_table(5) := '09A06AF3B3F24C00F6015523C00450B5F959792600FB80AA116002A8DAFCAC3C13807D40D5083001546D7E569E09C03EA06A049800AA363F2BCF04601F5035024C00559B9F956702B00FA81A012680AACDCFCA3301D807E222303D3583E1012FC6877DC8';
wwv_flow_imp.g_varchar2_table(6) := '749A60CBB6C4AD932E024C8074B1D412BC67C0F1BD4313989D9D0DBE81D56986232F7309DE28F93FC904483EA669FFC4851C3F54315148C00488E2AE53BE69F8C6A730E5A3BF194C4F4D63667A16E418D4126AB51A646832A0D16AA0376A61B4E861B0E8';
wwv_flow_imp.g_varchar2_table(7) := 'A5CFD3B9041C7FD43D1EA1C6AA95AB818C0C34B73605BFA3A1903DCD87434C80C7E69CF44D637C780263233E4C4E4C25E4C77AA34E1A23673A4C09D55FAA4AB11CBFA4A8146B4AAA6131FA873CD79BBE414BFB03E9FF33323250B4267BA95E3B29BFAB7A';
wwv_flow_imp.g_varchar2_table(8) := '028C0D4F60B87F0C93BEC49C3E9A15B43A0DAC2E332C0E13349A8CA4182A150F89E5F8C5052B51595A0DABC936EFA7EB6F5F44576F87F49929D380EC627B2A5E6DD19EA95A024C4D4E63A87B14E35E5F04D8F64C07CA0AD7C06AB6497F16931599462B32';
wwv_flow_imp.g_varchar2_table(9) := '2D768C7A3DF08CB931E21D86C73B88AEFE0EB4F7B646351811C1556883D1AC5F3483CAFDA191C1310CF58E468817E615A1AA6C2D6CE648C7F68C0DE1ECE52F8275724B9C309874727F7259CAA992009E7E2F86FBBDF30CA2D71A50595A83EA920DC87614';
wwv_flow_imp.g_varchar2_table(10) := '2832D6E4D4045ABAEEE34167131E743446D4B5659961CF595EAB26ED8D7DF3DEB320A70095656BE1C8742EA8FB95DB17D12950EB2F0DE3DE3E75626E7D4B91D9D353385ACB57B77637D6956F855E677862A586BD43B87CFB1CEEB737CC7B16B594594576';
wwv_flow_imp.g_varchar2_table(11) := '50AFB01C4A2801F6D43E0BA7D515F3B53CDE219CAD17ABF5572501BC9E710C768DCC33B6C3EAC2AE0DFBB122AF3C69BE39E0E9C15737CFCC1B1EE9F45A64AFB083FEBBD42594002FEC7B39EEEB88D8FAAB9200A4342DF379FABC9899999967F8D28255D8';
wwv_flow_imp.g_varchar2_table(12) := 'B97E3F6C318601713D254CE0FAFD7A5CBE791E339896BEA11E206785033AC3D292400901441CFB07CCA4BA215040F199E91969F587C8308BB951A056A3C5868A5A6CADDC019D363993D75E77073EBB7C12A363FE9E87F60B72562E2D099410E0CA9D4BE8';
wwv_flow_imp.g_varchar2_table(13) := 'EC6997DEDD643148BD982845B50408189036BD867A22578332CD36D4D5ECC69A95EB9262EB71DF18FEF8D75F606864507A1E0D83F2CA9CD25AFA5214B90418191BC6E9CBA782AF28C2CA4F28DEAA2740008CF1511F3CBDDE88FD807C5721F66C3E882C7B';
wwv_flow_imp.g_varchar2_table(14) := 'EE13FBE9887708EF9FF95FF82627A467D1A69933CFFAC4CF4DE401720970F5CE257408DAFAAB760E10CB616895888646A1F3034D4606AA4A3760DBDABD30E89F6C97B7A3B7057FBEF03E661E0FBB683E40A1148B5DE41060647C04A72F7D167CB5BC5227';
wwv_flow_imp.g_varchar2_table(15) := '68B75BA4C23D40146BD2FC80F60ABCEE8979F30393C18CDAEA1D5857B6458A8B49B4DC6CBE8A0B374EFBE7033A0DF2CA5C8BBE631CBE0F104F17D1C6FE017D9900312C4FF141433D2398F04ECE9372D9B3B177D341E46715C7F39B05BFFFE0DC7BE81DEC';
wwv_flow_imp.g_varchar2_table(16) := 'F20F851C2638F3176F28146D23309E2222B6FE3C048A67F5C7DFD3FC8026CA143E115AD6ACA8C1EE4D0712DA406BEEB88BCFEBFF147C5CC1AAAC45D92453EAFC3449B7D24E769A477D2E646AEE01649280C4FCF303DA3F985B36A54DB497F7FD2DF43AA3';
wwv_flow_imp.g_varchar2_table(17) := '8227F9457F79EABF403BC7541CB99952005D2A8BA76F14C30363C19FB0D84D70152C5ECF934ADD127D3613402172D3D2FE8157DA3F0894DAEAEDA8ADDAADF049C08DFB57A4DD622A142A414B8CA92AECFCD191650224E87114463DD0392CD5CEB1E7E3E5';
wwv_flow_imp.g_varchar2_table(18) := '67DF54FC24EFC428DEFBE4C7C17AF9E5AE948449840F7B167BCEA1189845ACC00448106CDFD8247A1FF9872F4E5B365EDBFF83849EF4C1B977D13BD82DD5A588518A1C4D6661E78F8DA65004A0C9AABB6B04168711D62C4B4A9716FBDA8682AB435525EB';
wwv_flow_imp.g_varchar2_table(19) := 'B16FCBA184FCF6EADDF3B8DA7051AA9BEC0326E1C31E6EF9234D241401063B87E11DF6EFB252BC0D9D59A5DDD664173A3639D0E1093EF69567BF8F2C7B4E423F33E0E9C6FBA7DF95EAD226132D3726A3B0F3CB43512802F4B6BAA5C3ECA1456FD0C1919F';
wwv_flow_imp.g_varchar2_table(20) := '99B453597428BEE7A13BB8245A55BA1EFB3627D6FA07DEF32727FF05338F0FDB17ACCE9267B9185274D28B56AC0285577B16064B28027436F5CF5BA20C55DB6C35C29E6B79E24966E8811A83DE88E3CFFD10E6C707C6437FAFA3AF15D79BEAB1AAA81295';
wwv_flow_imp.g_varchar2_table(21) := '251B623AF5BB1FFF07C67C7E872DAE4CAC2709FC003BBFB2F6432802846EEF6FA8D8825B4DD78371F80158689299E8FC8096407B1E0C0649B66DED1E6C5AB32D2AE2BFFEE29D60E467AEAB007B363D8F9C058E5AFEE68B77E07E1C259A5FE64AF8AC000F';
wwv_flow_imp.g_varchar2_table(22) := '7B94393F490B4300DA9CA21E2050BE7FE447F0F97CB878EB0C9AC3CEE9D2FC807A031A1A2829EEEE118C0EF9D7FFE9ECECF1E7DF5AB0FA7B9FFE18DEF1F987CEB7AFDF8B8DABEB22EAFCE1DCCFD133D8297D4EE7041239441FBEDAC3C31E799615860034';
wwv_flow_imp.g_varchar2_table(23) := '36EFB8374780370FFF03CC06FF41F49EC10E29F82CE064016868D24929FEE4381CE50AEA6D190A06C71DDAFE124AF22B1644997678BFBCFE395ABBFD3974A8D0019B1F1EFDE7883A27CFFF0A5DFD6D7E0224101DCAC31E79CE1E4D4A180290729D4D03C1';
wwv_flow_imp.g_varchar2_table(24) := '30E6379E7F2BE268E3BD47B770F9CE798C8EF937B002C56C33C29E137B7ED0DB3A04DFB83F28AE38AF044776BC260BF5D6EE267C79FDB414F250925F8643DB5F492A01D8F96599614121A108D0FD6030B83A736CDF09643B230FB1504FF14DE357F8F65E';
wwv_flow_imp.g_varchar2_table(25) := '3D26A7E7A23C03415F148F139ECC2A74D797E45E79E6045C51963D8958F7DBEFA2247F359CB6F9AB395DFD8F5090BD32AA2112ED01D8F99FCCF9A9B65004E87B34848931BF531FA87D11E52B2A174488C6E7976E9FC1BD4777E6C9507C3EEDC85AEC73C1';
wwv_flow_imp.g_varchar2_table(26) := '6D5DCD03525E502A6BCB3761F7C603519F1B3A9627B9BA9A3DB20ED084128032ADD18658BCC23BBCF11092F7BD5004A090E511B77F39910EADECDAF45C5C14063CBDB870E30B74F4F9C7E08142C169B45A34E6A17CA1FECD353A1073FCB9BF83D1107DF2';
wwv_flow_imp.g_varchar2_table(27) := '1CBA9A43F246BD09FB6B0F6365FEEA98EFF1E9A5DFA3A5AB5992A17301F1728BB2F3C735AB6C01A10810BA439B6DCFC3B167BF271B88875DF770F1C65978BCEE05EBECDD7210D5251B17FC7E747C4422D3838E7B4119BD568F1F4499F8863EE4ECB54FD0';
wwv_flow_imp.g_varchar2_table(28) := 'D07253FA28DE39615EEA946D5259824211207C29F4C4A11FC16854B6D449797CBE6EB8183CB81E407173651DEA6AF6CA0295CEFD9EBFF117B887FB51905D8C1777BF11B35EE8114983498FDC124754796EF965C1AF4848280290E6A1AB3594E46AFDEAAD';
wwv_flow_imp.g_varchar2_table(29) := '8A002161CADA70EBE1D7E8EC6B83C3EAC4DAD22D5127BD243BEEF3A2B1F5A694552E3C7344AC896FE84B794607F1ABCFDF097E142DF5083BBF6233CAAA201C01E8A08ABBC79F80CA6676E0F5036FA534F7CE475FFD06ED3DFEECD014174499234C06E577';
wwv_flow_imp.g_varchar2_table(30) := '68859E0EA3F825CA191428BCDA23CB971312128E00B4CCD9DD3C080A5BA0F2EC96C35853929CE456D1107EFFF44F31E099DB80A32CD3FBB61EC4AAA26A4506B9D17C055FDDF09F0EA312381BC0CEAF0846C5C2C2118010080D58B359EC78E3C0DF2B0646';
wwv_flow_imp.g_varchar2_table(31) := '6E050A67FEF4D2C9E0D95EAAA7D3EAF0E6A17F547C58FEFD333FC3C0903F6D39ED37D0B986D0A3971CCF2FD72AF2E58424004D86BB9B6957D87F787DDDEACDD8B5FE79F9A82420F975E3055C6BACC7D4F4A4743680CE08282DEEE13EFCE1DC2FE09B8ABC';
wwv_flow_imp.g_varchar2_table(32) := 'B483637B94A2294F5E480290EAA17301FAF7E11D2F6365DE2A79A8242845CBA00DADD7B1BEBC16142A9D4879D47D1F1F5FFC605E550AD5C82A9C7F555122CFE63A9108084B005235F4D822C5EC1FDBF7262CE6E59F06E46157234E5DFE307837AF46A341';
wwv_flow_imp.g_varchar2_table(33) := '4E8903FA254EA92E2281842600852FF43C9C8BDF77DA5C7861F7EBC128D1E56CD096AE269CBA741233F04FE62512ACB40B979B73A96D20340108DCD04036FAB7CDE2C4D19DAFC296197DB369A90D12FAFB2D9D4D3875398C04DC1324D544C213409A0F0C';
wwv_flow_imp.g_varchar2_table(34) := '8D4B3742062EC2B018AD38B2E355B81CCBFF8E5BEA093EAFFF10D333FEB48C3C1C4AAAFF8B150D1A0B1ABA1BCCDD3547025AAFDF5CB10D9BD63C058D7669AF2B8A675226413C8412FF5E153D40001E1A0E0D768ECC4B79EEB464494BA4C5852589A3B808';
wwv_flow_imp.g_varchar2_table(35) := '359904A901595504200829A31BDD12393FD37306F29D45A829DF80F2C22AE8F58B7F61851CF3F2C4580E4ACA64544780003CE161C581CFF55A234A732B50515C83DCAC7C890C3AFDF2B9158527C6CA1C3C9EB46A0920F506E353522AC549DFFC645A01D0';
wwv_flow_imp.g_varchar2_table(36) := '34D042ABD54197A183C16884D16084C96886D56483D56283D56C97767DB3EC79F1704EEAF70F3A1BA47D82E07BF23E41C2F8AA9A0001D428A7A8D73381F1115F70F34909A2146F54925F8EB2C23528CA294D69F469E0BD784EA0C4420BCB320142B0A1D8';
wwv_flow_imp.g_varchar2_table(37) := '219A28D3DFF4E40CE8AEB0D0CB30E4409E69B662F39A3AAC2DDB8C8C0C8D9C2A09CB449D13F03E81223C990071E02202D08E3225DEA5DC408162B55831E2F59F3B88566878B4B9AA0E35251B534A042681227F8F106602C8C08F2EC2A05E21500A720AF1';
wwv_flow_imp.g_varchar2_table(38) := 'F4BA1DD23F0746063030D48BB6CE560C8FCECF3744DFE7B8F2F1DDEDC7123A2423E3D524115E1D928B54A41C13200E76B19C3FBCEAF098072D5D0FF0A0F5FEBCAFA83738BCE3185CB6D4ED3C33091223011320066EE1CE9F9F5380A7D66D8706B1C7F674';
wwv_flow_imp.g_varchar2_table(39) := 'C1F4ADA66FD1D3EFBFF9858A4167C481BA17509C5B9698A564D4A2CC169F5DFA635092C326E283C6045800A3818EE1603E2012C9CF7EECFC0A26B60FBB9A71AB813254FB233AB51A2D0ED6FD0D56E6A7EE5C02AF0EC577FA5009264014BC92E1FC81C7F6';
wwv_flow_imp.g_varchar2_table(40) := '7BFA507FE30226A7FC1368268132074DB53413200CE1643A7FE0D11EEF102E7C730E9353FEB48D4C8254BBB5FCE7330142B04A85F3C722C1E1ED2FA328B754BEB5144AF270283E604C80C718853B7F515E11B6D66C47467C0C71BFBD110FDA9A51B5AA06';
wwv_flow_imp.g_varchar2_table(41) := '2B633874784F40F7051CDAF612934006C6A912610200E86FF780C22102A530AF084FD56C9785F99D8737D1D4D228C9D241F8EFEC3C12B31E934016AC8B26A47A0244B4FCF9C5A8AD8E7EEF57B855429D9FBEABA958878AE2AAB8C623129CADFF2228B758';
wwv_flow_imp.g_varchar2_table(42) := '3D019F318E348DAA0910D1F2E716A176ED3664C419F850B6A1BB212D3FC15A515A89EAB2F571874C742CF3FABD6FD0DAF1709E35880494BAA570814B34E2B24A8600CF0998004104C25BFEC2BC62D4D6D42DBAF3D366D5CC8C7F9F8052A91F5A0412704F';
wwv_flow_imp.g_varchar2_table(43) := '30470455F600CBA5E5A72B5B339D66D005DF811B68168B047CD0DE4F02D51160A99CFF5AE35529602E50C8F929012E153A9E49D73B3109648CE3922CA22A022C47E70FD893499064CF96F938D51060393B7F2C121CD9F52AF25C4532CDA95C4CED136355';
wwv_flow_imp.g_varchar2_table(44) := '1060B938BFD569962EE68E55C27B028A22FDEECE634C02E5DC9655437802843B7F71FE0A6CA97E3AE5AB3DE1637E39CEBF504FC02490E5CB0909094D8068CEBFB9FA696852BCCEFF24CECF2448C88F13AE242C01C2D7F98B0B56607355EA9DFFDBC6AB78';
wwv_flow_imp.g_varchar2_table(45) := '14B2DA4337CF3B72630F7B16B25EB4E1D0D1DDAF22C75190B0C1E35554DB1963210990CE2D7FB8834EF91E2F913EBEF38CE28D8EEE4A3D0942F709B43A0DF24A9DD068539BE5221E3953F1BD7004580AE79FC12CA8E50F5DE75732E68F67D8E5400293C5';
wwv_flow_imp.g_varchar2_table(46) := '80EC15F678AF9A76DF0B4580A518F690F35F6BA8477B575BD0F8C974FEE09C60097A82BB2DD771EEDA6741BDECD916D8B2955F01BB9C59210C01DCDD23D23D008142AB3DA99EF04ACE7FB71EEDDD73CE9FE934C199979A6B9896A227387BF51334B4DD94';
wwv_flow_imp.g_varchar2_table(47) := '60A520C1828A2C6834724E492C67B79F7B37210840B1FC34F4099444E3F9A93E4575D694AD9765BD6F1AEAD1D6F528289B4AE78FD513BCB8FBF5885BEA65292043687A7A0A3FFFFC3F313E3E26496715D961B61A64D44C0F112108D0D3E20E666D3319CC';
wwv_flow_imp.g_varchar2_table(48) := '78A6EE39D00518B1CA9384342F76CB1F6F624C3AD3C4584992DED1B1615CB8F91774F6B5498BC285392BB163C37E649A227BAFCB77CFE05AC315E93544BBAE35ED0940199E299A3250766EDE836C47AEB0CEBF504FE027C16BB27B824F2FFD1E2D5DCDF3';
wwv_flow_imp.g_varchar2_table(49) := '702A2FAAC081A75F8AC06E706800BF3DF3DFD2E73ABD16F9E5AEF468DE65BC65DA13C0D3EFC570BF5752D591E9C4DEA7F62FAAF32F658B38E99B463F45913E5E225542829F7DF46F11177253FDEF1DFEA708FC666767F13F1FFD3B7CD313D2F8BFB02275';
wwv_flow_imp.g_varchar2_table(50) := '19EE64F86C5245D29E00FD6D1E8C7BFDE7792B4AAA5053BE2E2640F7DA1B70B7E9565046D198BFB11E6D9D8B3BE68F67EDA824D87D1C59B69C98559510801EF4CE9FFE15341F6002C4B3C8227FDFF3D01DBCE0A26EFD4E29835BACF2E7BF9EC4F48C3F49';
wwv_flow_imp.g_varchar2_table(51) := '9522E70F9BF02E65CB1FAE5F3809CC06338EEC3A2E5DDEB150513204F278DDF8D5A99FF01068917D5BD6CF7536F50773F87F67C70B301862DFEF45294C6E37DDC49AB24A5497CA5BEDF9BAB11EEDA12DBFC304677E6A963A65291D45281A098EEE3A0ED7';
wwv_flow_imp.g_varchar2_table(52) := '0224503209BEF5F00ABEFCF68CF4ABA26D88A5FD10284000BA8CE2E0B6A3301893779F171D60BF7AE7323A7BDA832E97B90C9D3FF0721124305A2091E009B3529FFCF297E8EAF36320DA6658DA13A0FBC160F0C6C75D1B9F41962B2BD146745E3DC9F96F';
wwv_flow_imp.g_varchar2_table(53) := '5F42676F47F0F3E534EC5948C9A83DC1EED713264167FF237C78FED7C19FA315205A0912A5A43D0142C31F36ACDE8AB2154F9E7E3C5ACB9F0ECE1FAB27A0CD32875579E3F0DBD33FC5A0A75FC8E10F2995F60418758FC3DDE3BFAA6845763936D66C82F6';
wwv_flow_imp.g_varchar2_table(54) := '09A216A33ABFCD0857A12DAD1A3DBACEA9EF91279872C562CA94D230E6380B65E931EEF3E2E3AF7E875EF7DC1D07F9652EE80CE2B4FE421080E263BA1F0E4A46D5EB0CA8ABDA83AC1C872C23870B451DF6A4A1F3077B82301268345A3C5DBD139B2AEAFE';
wwv_flow_imp.g_varchar2_table(55) := 'BFE95B389EE7517733CE7CFD31C67CFEF00711C7FE01BDD2BE07204542F7026C6607766CDC0BA349D96DEFA2B4FCE1A496E6046D732957E8FBC29C155855540997351B4E5B0EB41A0DFA3DBDE81A6843677F1BDA7BE6D2B790BC258D1B81782DA1100408';
wwv_flow_imp.g_varchar2_table(56) := 'ED052403BB566053752DF432BBEB89299F14D5197AA5914846A77C43142C187ACB653CC7087CBF18017E72DF25157242108080A18BAE07BBE66E69B41832B1A9F229646767C73C01DC3DD8896B77AEC23739971DDA6C33222BCDC6FCF19C83C219BC4313';
wwv_flow_imp.g_varchar2_table(57) := '181EF0061370C5AA43EBFDF65C0BF4495C568EF78E4BF1BD300420F04227C4D2040719282BA890FE743A2D343A0D7C333EB847FAE11EEE43FF503F3C9EB9306AA9BBB79BE02A585E9B5CC9760C0A1FA706636A621AD353D3D246221D7B3498F5305AFC7F';
wwv_flow_imp.g_varchar2_table(58) := '222D75C6C24F280290A213DE490C74D0EA07053CCB2F44166AF1E8103B17F520201C01C87434E61DEA1D9D77B9752C931A4C7A38F33385EFEED5E3D6F23515920001F57D6393528F406706A62767A4EE7E76165277AFD56B6030E9A46EDF9429CE0927F9';
wwv_flow_imp.g_varchar2_table(59) := 'A667496998FCF6A913CAC60A8C1B232010024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE';
wwv_flow_imp.g_varchar2_table(60) := '2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C';
wwv_flow_imp.g_varchar2_table(61) := '33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009';
wwv_flow_imp.g_varchar2_table(62) := 'A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA28478009A01C33AE2110024C00818CC9AA2847';
wwv_flow_imp.g_varchar2_table(63) := '8009A01C33AE2110024C00818CC9AA2847E0FF00A62385F5910B0FA90000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5147539867553996)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A866000000017352474200AECE1CE90000200049444154785EED9D797054D79DEFBFA717A9B56F20811008108B596CB0C1ACC6062C09DB31B1E304AF4110D7C4C9CC5F99FC';
wwv_flow_imp.g_varchar2_table(2) := '13CFCC8BD538A9725CF5DE9B4CD57B2FE3641E01E18CE325653B763C3602B39B7D11600C66139BF67D6DB5BAFBBC775AA8D52DB5D4EB3DF7DEEEDFADA2A852DF7BCEEFF739E77CEFB967F91D06BA880011885B022C6E3D27C789001100090055022210C7';
wwv_flow_imp.g_varchar2_table(3) := '044800E2B8F0C97522400240758008C431011280382E7C729D089000501D2002714C8004208E0B9F5C27022400540788401C13200188E3C227D789000900D5012210C7044800E2B8F0C97522400240758008C431011280382E7C729D089000501D200271';
wwv_flow_imp.g_varchar2_table(4) := '4C8004208E0B9F5C27022400540788401C13200188E3C227D789000900D5012210C7044800E2B8F0C97522400240758008C431011280382E7C729D089000501D2002714C8004208E0B9F5C27022400540788401C1320011856F8D63DAB4DC05413D06DB2';
wwv_flow_imp.g_varchar2_table(5) := '3860E416B381F7990C48301AB8DD6680C368E8372410370D361AB3CBCE6172BA5882C505BBD3C5121D2E66EB77D94C7002290EA0DA615DB3D7A141D35533292E2BF2AF766F2A72BA5C0BC00D0B18E30B38678560C86540BE6A2541194B23C0811A703430';
wwv_flow_imp.g_varchar2_table(6) := 'C66F70CEAAC05C5560CE33D6E2FFBC26CD088D6414170260DDB9792133B8D673178A19B0088CA568843F99A125029C770338C119DB65303A3F796DEDDB555A324F095B625200ACE73724A0C652CC98E149703C0986C94AC0A334639C00E7D701FC15609F';
wwv_flow_imp.g_varchar2_table(7) := 'F0FC9E03D6F9EFDB63CDE3981200EB9E1FCE60FDC697C17819C026C55A61913F6A12E07738C776985D7FB4AE79FB8A9A9644336FDD0B8075CF865438929E05F02306F65034E1505A446014020738776D85D9F68175CDFB5D7AA6A46B01D8B2B3EC7B00FB';
wwv_flow_imp.g_varchar2_table(8) := '1518E6E9B910C8769D12E03809E6FA97F2921D5FE8D4037D9E0E6CADDCBC1AE06F3060995EC193DDB14380034700F64FD6926D7BF5E695AE7A00EEEE7E7FF21F18C3F37A034DF6C63E01CEF9DB30F7FEBD9E3E0B742300D6DD3F5C0197710703A6C77E55';
wwv_flow_imp.g_varchar2_table(9) := '220F754CE02A73E1B9D7D66D3FA9071F742100D6CA4D65E0FC0F8CB1043D40251BE39B00E7DC0EC67E6C2DD95EA175129A1600CEC1B65496FD9A31F6CF5A0749F61181E104385CBFB696ECF8A596C9685600DC8B796A93DE6160CF681920D94604C622C0';
wwv_flow_imp.g_varchar2_table(10) := '810A4CECF9B1561711695200DC1B721C533E64604F52F522027A27C0C56A42D38DEF6B712392260560CBCEB2FF04632FE8BDE0C97E22304840CC10584B2B366A8D88E60460CBAEB2DF80B35F680D14D943042226C0F89BE5C515AF469C4E1413D0940058';
wwv_flow_imp.g_varchar2_table(11) := '2B37FE8CC1F0AF51F48F9222029A22C0E1FA476BC98EDF6AC528CD08C0EB3B37AD7401FB1983412B70C80E221075029C3B5D8CAFDE52B2E360D4D30E23414D088018F167B5C917001485E1033D4204744580737E05F9BDF3B43033A00901A0EF7E5DD55F';
wwv_flow_imp.g_varchar2_table(12) := '32361A0434321EA0BA0058BFD8389F3176068C19A3C195D22002BA20C0B99331C3FDAF956C3BA7A6BDAA0BC096CAB28F00F6949A10286F22A00E01FE717949C5D3EAE43D90ABAA022036F83097F1909A00286F22A02601175CABD41C1054570076961D62';
wwv_flow_imp.g_varchar2_table(13) := '8CAD50B300286F22A02A01CEF7959756AC56CB06D504C0BA6BF3D38CF30FD5729CF225025A21C0197BDC5ABCED7335EC514D00B6EC2CDB0BC61E51C369CA9308688A808ABD005504E0D7BB5F2C74BA4CD701A64AFE9A2A7C3286088073838B17FD72DD0E';
wwv_flow_imp.g_varchar2_table(14) := '11865CEAA54A03DC5259660558B9544F293322A069027C4B79498555B689D2054004F9787D579978FB17CA7696F223029A25C0F9F5D74A2A8A18039769A37401B0566E5EC6C00FCB7492F222027A20C0C1965B4BB61D9169AB7401A065BF328B97F2D217';
wwv_flow_imp.g_varchar2_table(15) := '01F99F01F20560679958F6BB405F0543D612010904383F5A5E5A21F5AC0BA90260DDF9723E638EDB34FA2FA13251163A24C079227AB35E2D79BF5D96F1920560E366C60C7F94E51CE54304F44680FFFF5078D6E26D7F9665B75401D8B2B3ECDFC1D84F64';
wwv_flow_imp.g_varchar2_table(16) := '3947F91001DD11E0FCADF2D28A9FCAB25BB6001C01634B653947F91001DD11903C0E204D00ACDC6A60BBAE75012C49778542061301490438470F4AA6A55999D525234B7902B073F342C6F869194E511E4440CF04B88BCDB1AEDB7651860F120560E34F19';
wwv_flow_imp.g_varchar2_table(17) := '33FC4E8653940711D03301990381D204800600F55C25C976A90424C60B94270095659F036C9D5490941911D0250179A1C2E40900AD00D4655524A35520C079557969C5421939CB1380CA4D7500F26438457910019D13A82F2FD93E41860F5204406C01DE';
wwv_flow_imp.g_varchar2_table(18) := 'B2ABCCCEC04C329CA23C8880CE09F4BF56BC3D51C6D6602902F0D68957CC75AD7D769D170A994F04A411E0A61B6619C7894B1180BB477FF549A3471911019D13E0137B12651C1D264500FEE7571B923ABB937B745E26643E119046202DA527F9E72BDEEF';
wwv_flow_imp.g_varchar2_table(19) := '553A432902603DF14A326BEDEB56DA194A9F08C40A019E9598625DFC7BC55F9A720460CF8654E648EE8C95C2213F8880D204B8A927CDBAE6FD2EA5F39122006F1E7C39CDD6EBEC50DA194A9F08C40A014B9231FD170F6D55FCA5294500AC9FBD94CECC26';
wwv_flow_imp.g_varchar2_table(20) := '69514E62A512901FF14B80F73B32AC4FFC49F197A6140178E3C08B59769BB9257E8B933C8F36817EBB13E684D83D513E113D99324283910044BB66527A8A12E86AED85F8E7727024A698919D9F061683074C7113CBB2AED9D6A6284C59C783530F40E962';
wwv_flow_imp.g_varchar2_table(21) := '8CEDF439E7E86EB3791ABEB7B709C926E44C4A8F3911200188ED3A4DDE0541C0E51A68F8DDE28DEF1CFDC09CC46433B227C5564F800420880A126BB7B89C2ED86D0EF4F739E1B03BE17438DD5D5DF177D100980160060683C1008391C19C6882253501A2';
wwv_flow_imp.g_varchar2_table(22) := '01C4D225FC1D78E3DBC05DBE0D5FF83EBD7026BA7BBA505B7FC7E3B6E0203E0762E522018895920CC28FDECE3EF476DA61EB0A6FBB841005D10092D313752D06A2E18BEF7BD1F8F9B08878EE863FA508D30A6621D198E0A67AA86A1F5ADB86C696C71766';
wwv_flow_imp.g_varchar2_table(23) := 'B84531162E12805828C5317C70F43BD1D5D20BD1F88757F6485C37251A919A654172BA259264A43EEB140DBFA5173DED231BBE30A4A87026A617CC44A229D1C7AEF357CFA0FAF6C089DA46B30179D3B2A4DAAD646624004AD255316DF196EB6C1E78CBF9';
wwv_flow_imp.g_varchar2_table(24) := 'BB5293D39195968D244B0A921293919C38F0BFC96446774F07BA6C5DE8EEED44576F271A5BEBE1743AFCA663303164E4A6222975E06DA9D54BBCF13B1AFDAF782D9A3203D30A66C2621E2966BDF65EEC3EFCB9C7AD8CBC14A464E847F402950709402042';
wwv_flow_imp.g_varchar2_table(25) := '3AFC5D34FA8EA69E11DFB5E9A9999851301BD326CE4676FAF8903CBB557F15371BAEE14EC34DB4778D9C35B2A4252033370506A321A47465DD5C7BA579440F68DA94E9282A98EDB7E10FDA75EEEA69DCB85D1D936F7FE1140980AC1A28299F96DA4ED83A';
wwv_flow_imp.g_varchar2_table(26) := '7DBFF1D352D2F1C0ACE59835657E54ACA869BA89A317F6A3A9B5DE273D31609891A7CDDE40CDB7CD1E5B0BF2A7E09E69F360318DFD26EFB5F760F7E12F62F6ED4F021095E6A0AD44EAAFB7C2D93F34B2C59801ABEF2FC58CC9F3A26E6875EDB73876E1C0';
wwv_flow_imp.g_varchar2_table(27) := '881E8116BBC9DE02F0F092B5484FCA08C8E3ECE553B859732366DFFE240001AB80FE6EE86EB7A1BD7EE48EE809E3F2B1F2DEE290BBFEC11038747E172E5CADF2B9357D7C3252B3B4733853A802D0D3D78D2F8FECF4F89439214557039EC1941B0940B094';
wwv_flow_imp.g_varchar2_table(28) := '74769F18F917035E23A6FB1830A7F03E2C99BB0A097E06BC2271F3CA9D6FB0EFF41770399D435DE6DC14A4646A63C0CC5B00563DB81619C963F700AA2E9FC4AD9A9B31FDF6270188A4C6EBE0D9BEDE7E776F402CF6F1BE12132C5874CF72CC9BF64054BD';
wwv_flow_imp.g_varchar2_table(29) := '68E968C07F1DF9103DBD43DBCBB5D213084500E2E5ED4F0210D5EAAFDDC4469B15C84CCFC6AAFB8A31216772D48C1753887FD9B7037DF6A1E947B17CD692A2EE3461280270E6D271DCAEBB1DF36F7F1280A8557BED2734D6BA80A9F933B07CDE6AA406E8';
wwv_flow_imp.g_varchar2_table(30) := '1607EB657DCB6DFCF5E0BBC0DDD5B5627620775A160C06299B42FD9A19AC0074D93AB1F7E8AE98FFF61F7490A60183ADD531729FD8DFDEDED0057B8FEFC21EA3D1847B8B1EC0A2D92B603044BEFFFDE2CD2A1C383DD49092331391999BAA1A456F015830';
wwv_flow_imp.g_varchar2_table(31) := 'F701A45AFCDB72F5F665D435D4C6C5DB9F7A00AA5547F533EEEDB2A3A3B1DB67CA5058959C948AA573576146C1DC888D3C74B61217AE9FF5A49333391D8949F23714896DBEB597438F1313AB23FFDE054B3D8088ABB97E13100D43EC84EB6A11AB067DFD';
wwv_flow_imp.g_varchar2_table(32) := 'C8CD9A80550B4B239E36FCD3CEB73C8382621D7DEED44CA97BEA858FCD773A46F47802955AACADF91FCD5F12804035210E7E179B64C4B4616FC7C83355E64EBF0F2BEF2D099BC2F9EB2771F8EC5EAF6FEA54F76E42199768FC2D773AD1D7D31F527662CC';
wwv_flow_imp.g_varchar2_table(33) := '226B629AAE773C06EB300940B0A4E2E03E1123A0BDA11BFD36DFF18182BC423CBEEC07611378FBF3DFA1B76F60238EACFDF4FEDEFCB11AD527EC82A1BD0091A08BDD677B3A06361389202183D7CA056B30776A78EB06AA2E1FC5B10B073D694D9891ADF8';
wwv_flow_imp.g_varchar2_table(34) := '8C40F3ED0E9F37BF68FCE30A022FFF8DDD52F5EF19F500E2ADC483F45784C96AAFEF720710115776FA387C7FCDA6209FF6BDADABA703EF54FEC1F3C7AC89A9484A53E633C05FB73F1643798555107E1E22018816C9184C47CC14B4D60C9C19919C988A97';
wwv_flow_imp.g_varchar2_table(35) := '1EFB49D85E7EB0671B5A3B0676E489ADC3D913A31F568B1A7FE8C54302103A33D59E10517DC098B4E01B4DB7DB3DA3E76256E0A9875F0ADBF76317F6A3EAF271F7F32288C884E9D961A7E5EF417FDFFCE2CD9F53901ED57C622D3112009D9468674B2F3A';
wwv_flow_imp.g_varchar2_table(36) := '9B0606D244382E117C2341C13975EFB7BFC873D9FC47706FD1E2B06935B6D5E0A37DEF789ECF9F9513765AC31FA401BFF051920084CF4EEA93DE6FE3C18C45573A637C0A8CA6E846E1110DAAA1BACDB3482835390DCF17FF38E2F9FB3F7CFC3F3CCC72A7';
wwv_flow_imp.g_varchar2_table(37) := '65C2648E7CC5E1686FFE580BDFAD54652301508A6C94D31D1EE863307911C23B252B0969D9491137D0C13487C7CF2B59B21E5327CEF2EB517B570B325283EBCEEFF8FCFFC0D63770147D34560552E38FBC92910044CE504A0ADE31EDCC2633FA1DBE8B5B';
wwv_flow_imp.g_varchar2_table(38) := 'DCC139C7A7443CBA2E1605355C6FF5AC0C9C985B8027973FE7D7C73B8DD5F8ECABBF4004185D32F721144D9A33268B0FF6FC11AD1D034B72239D09F0DBF853CCEED37BE80A9E000940F0AC54BDD37B33CBBA654FA3B1AD0E55974F8C88D69B906442466E';
wwv_flow_imp.g_varchar2_table(39) := '4AD871EBDB1ABAD0D336B42270C3DA1F2133CDFF1B7ECFA9BFE1CAAD8B1E2E59E93978E8BE4747DD5EFCE9A13FA3B669E0908D48E3040CFF24A201BFF0AA27094078DCA43E25E6E4EBAE0C6D66796CC5F73079FC7477D8EEA317F6E1EAED4B23EC494A4F';
wwv_flow_imp.g_varchar2_table(40) := '7437326308517AFBFB1C68BC3174BAFADCA2055839BF78545FABEB2EA3F2E85F47FCBEFA81759839796400D2CAE31FA1BAE6AAFBFE942C8BBBC712EA456FFE50898D7D3F094074792A969A770FA064E97A4C9D30F44DDED4568BFD5595686E6BF4C95F8C';
wwv_flow_imp.g_varchar2_table(41) := '0FA4E524BBC3720573B26DD3AD76D87B0796018BA8412F94FC1866D3D8813C44DE07CEEEF689103C65E274AC5BF2BD112C221500FAE68F7EF52201883E534552ACBBDAE239B872CD038FF98DF27BF9D6D738FACD01F4F6FA0605153BDBD2C5F8C0188777';
wwv_flow_imp.g_varchar2_table(42) := '0C9FF67B68E1A39853B830685FAA6B2FBB43857774B5A178C993EEB307865F91080035FEA08B22A41B490042C2A5DECD0D37DAE0E81B88ED27827A2E98B9C4AF31A2A19CB87800E2408BE1A7F9B8C707F252614EF09D7E1B3EED9793391ECF3C52E6377D';
wwv_flow_imp.g_varchar2_table(43) := 'B1ACF7D0F9DDC84ECBC1C299CB02F610BC13095700A8F12B57EF480094631BD594BD07BDA617CCC2A38BD68F997E574F3B0E7FBD17D5355746DC27A2F3A4E7247B4EF1193EEDF7DD879F475ED624BFE9EF3EF929AEDD1D7348B22463E57D6BFDBEEDFD3D';
wwv_flow_imp.g_varchar2_table(44) := '5C79FC638F3DE2B3440C5606BADC8DFF7687E7D3C4FD7942A3FD81B005FD3B0940D0A8D4BDB1BDB11BDDAD038136C5B49BF83E0FE6AA6DBE894367BFF4ACC31F7C469CF49B9693E43E06DCFB1C81E905B3F1E8A227474DFAF3231FE056FDC0611983D768';
wwv_flow_imp.g_varchar2_table(45) := 'DFFCC3133978B612DFDC8D1014CCEE3C31F8D9228279DC1D97A0C61F4C8987760F094068BC54BBDBD66D7707B718BC36AEFB07582CC11FBCF1CD8D33387EE1904FB4DEE1CE88813FB1E32F65947879E2FE7E871D47BEDE8B8BD5E77C1EBF7FF6122CBE67';
wwv_flow_imp.g_varchar2_table(46) := 'D5987C4E5C3C88D3978EBAEF11C23371C6E80B88E8CD2FA7AA9100C8E11C712EC3A7028B17AFC7B449FE57E78D969968BCA2119EBF7A7AC42D96040BBEB37203B2D37383B2B5BEF50EF69FD989B6BB0B7B86CF4CF84B64F8B4E168CB81E9CD1F541144E5';
wwv_flow_imp.g_varchar2_table(47) := '261280A860949388F734DDD4BC992859F6DDB032EEE86EC3A96F0FE37643357A6D3D9839650E96CD5B034BC2E83D8AE6F63AE4644C1891DFD7D74F21C1948899419C3DE87439B0F5937FF3A4919A93E41E8BF0BEA8F18755A4613F440210363AF90F0E3F';
wwv_flow_imp.g_varchar2_table(48) := 'F7EFD9B52F23232D4B7143BE3CF5375CBD7511667302EE9FB974D41988600CF9F4F0BBA86D183874030CEE20A1839B8244B7BFE956874F48320AE6110CD5F0EF2101089F9DF4274503A9BFD6EA590F30B3603E562F5AA7B81D159FFF6FF4F50D9DF42376';
wwv_flow_imp.g_varchar2_table(49) := '072E9FBF7AD40D42631934FC3360304620357EC58BD16F062400EA700F3BD7CEE61E74360FECA8331A4C786EEDDF212525F0745AD81902B874F32CF69FAE1C91C4E3CB9F4141EEB49093FEDBE1F750D370CBF39CD8BA2B7CF20E464A6BFB43C61AD60324';
wwv_flow_imp.g_varchar2_table(50) := '00616153EF2171C497D81A3C18C7BF3077064A973FA5B841E2E0CF7DA73F4793D772E3D156240632A6ABB7037FD9BB1D76FB40BCC1E19798E7CFCE4F0B6AF972A0BCE8F7B1099000E8B08688D0DDE2C0CFC16BC5FCB5985774BF144FCE5D3D8193970EBB';
wwv_flow_imp.g_varchar2_table(51) := '83847E67F9068823C5C2B96ED65FC517473EF2DBF8694B6F3844C37B8604203C6EAA3E257A016269F060D86E7196DFD3AB5E444E66705378AA1AEF95F9D9ABC771F4FC7E1F73B47092B056F8C8B0830440066505F2E8EBED47F3AD0E4FCA6275E0F756BF';
wwv_flow_imp.g_varchar2_table(52) := '048BD9775A4D81ACA39AE4B96B2770E4DCBEA13419DC413DC418005DCA132001509EB162397434F7A0EBEE80A0C82433330B4F2E7F164909EA9DC21B8EB3E7AF9DC4E17343C787896DCCD9F92402E1B00CF5191280508969ECFEE19171D2D2D2F1C4B20D';
wwv_flow_imp.g_varchar2_table(53) := '484FCED498A5639BE35704444F40C1C8C7BA02A490B124000A819595ACBFC330922C497862F9B3EE813A3D5D6255E15767F7784C76F7044804142D42120045F1CA49DC2D02359DE8EB1E0A142A46E717CC588CFB672D87C110DDB0E14A7A4522A024DD91';
wwv_flow_imp.g_varchar2_table(54) := '699300C8E5AD686E42046C5DBE73EB29496958367735440C01BD5C2402F24A8A04401E6B2939B9837B881384860EF675E79B999A8D39D3EEC38C82B9636EFA9162641099D098401090A2700B094014206A2D0947BF136DF55D9E73FD7CEC63C094DCE998';
wwv_flow_imp.g_varchar2_table(55) := '55301785F93335FD79403D01E56B160980F28C55CB41AC16EC68EAF62C1BF6678838F55784F64A76FF4B455262923B20484A723A522D6948494A57B5C7307CB1100D0C46B73A91004497A7E65213AB067B3BEDE8E9B0A1DF36105434D4CB92988449B985';
wwv_flow_imp.g_varchar2_table(56) := '98923B0D53F2A623C16C09358988EEA79E4044F8C67C98044039B69A4BB9DFEE444FBB0DBD1D7D9E2DC5E11839717C0116CF5E31EA0940E1A419E819EA09042214DEEF2400E171D3FD53E20C409793C3E570C1E970418C1B78AF2A0CC6C1C913A662C99C';
wwv_flow_imp.g_varchar2_table(57) := '87919D3E3E98DB23BEC7DFC0A05836ACE431E9111BADF1044800345E4032CC1361B89A6FB7FB7C226467E560D1BC6510E700B47434A3B9B5114DCDBE270F0DDAB664DE2A2C98E1FF9C8268DB4F22105DA22400D1E5A9BBD4061ABF6F18AEECCC6C2CB977';
wwv_flow_imp.g_varchar2_table(58) := '254C06DFADBE3D7DDDB859578D1BB7AF8F389DB87062114A1E7C4ACA1E7E7F6302D41308AFEA910084C72D269E0AA5F17B3BEC703970A3F62A2E577F0B8763E02C417165A667E3F1A5CF20353943713E2402D1414C02101D8EBA4BC55FE3CFCACCC1D27B';
wwv_flow_imp.g_varchar2_table(59) := '578C78F38FE69CDD61C737D7CEE256ED50782F113874DDD2A73031678AE24C44709223E787B6128B2942EA0984869D0420345E317177B86FFED19CBF72E7122E5EB9E0F9D96034E289E5CF481101EA09445625490022E3A7BBA7FDC5DD17037E4BE607FF';
wwv_flow_imp.g_varchar2_table(60) := 'E6F7E7F49DA65B38FDF5095544800606C3AF862400E1B3D3DD937E1BFF28037EE138D7D0568763670F7BF621504F201C8A729F210190CB5BB5DC466BFC0FDEBB12E661A3FDA3192966019213C70E41DED05E8763552402AA15748819930084084C8FB78F';
wwv_flow_imp.g_varchar2_table(61) := 'D6ED7F70FE8AA01ABF8B03A72E1E415D432DB232B3B172C1236362686CAFC7D1AAAFA827A083CA4202A083428AC4447FA7EC8A6FFE601BBFD8557CECEB43686C6AF09851BCE23158CC639F4CDCD4D18023670E6947040A329060092F847924FCB5FE2C09';
wwv_flow_imp.g_varchar2_table(62) := '80D64B2802FBDC8DFF4E87CFB6E0D116F9F8CBC6C99D38F1F51134360F35FE828993B170D6E2A0AC72F704CE7CE53330F8D8D2A73169FCD4A09E8FE4A69103830C3905E92402C3A092004452CB34FC6C541AFF85233E6FFEBC7113B078DE7271A667C04B';
wwv_flow_imp.g_varchar2_table(63) := 'F41C4E7C7D18F54D75BEF732E0F165E11D291630D361378C9C22241118CE900420D45AA583FB35DBF807D94914816F6E9CC1C133BB3DA5C60C2402DE55980440070D3A1413D56EFCC2D6E3C3DEFC09C926A46625A1E54EA78F2BE11E2E1A0A0F712F89C0';
wwv_flow_imp.g_varchar2_table(64) := 'E8C4480042AD4D1ABE5FEDC6EFAFDB2F1ABF589ECB18435F4FBF7B4CC213AF907A02AAD7261200D58B203A06F83B1F2094013F7FA3FDB9E3F2F0E0BC15617FF37B37FE412F4904A253DED14A8504205A24554C271A8DFFF8D75FA1A1A9DEE3C5F871B958';
wwv_flow_imp.g_varchar2_table(65) := '3C77198CCC18D0B3406FFEE109900804442AED06120069A895C9281A8D7FF868BD928D9F7A02CAD4837053250108979C469E13C13CC41B75F00AB5DB1FF5C69F6472CFB78B6FFE4097D67A02E326A7C39C185F8B85480002D5520DFF3EFC24202D347E71';
wwv_flow_imp.g_varchar2_table(66) := '969FC110B8F17BF7045A6A3A86429733A074E95328CC9BA138797FB303F1260224008A573365328885C63F48C6DE3B303BC05D77FF4222A04CA5F1932A098034D4D1CB48CDC62FBC387EE130EA1B8756F8252499DCA7F886F2E61F31302844E0B6D71421';
wwv_flow_imp.g_varchar2_table(67) := '80D265927A02D5A771B0EA4B8F4962B1D0B829193027041E008D5EA9AA931209803ADCC3CE35DA8D7F5CF638F7C6A06046FB85D1A72E1E454D7D8DC7FE68347E2DF6048C6603C6176646246A6117B2C407490024C28E34AB96DA4ED83A874EFF8DF49B7F';
wwv_flow_imp.g_varchar2_table(68) := '5CD6383C78AF361ABF674CA0B71F2DDE9F03008A973C89691367478A2FE0F3C3F70E58D212903D312DE0737ABE81044027A5D75AD7E53ED167F00AA5F18B674E5E3882DAC65ACFF3A2F12F7687010BAE9BABE49B3FA8CF0131303841F981C1436777E3C2';
wwv_flow_imp.g_varchar2_table(69) := 'F5331E93D2C727BB9731C7EA4502A08392751FF9DDD81376E31FDE78B5DCF8D5FE1C10EB2A3EDEFF0E1ADB06C452441A9E38234707B5243C134900C2E326ED29BBCD81A69BED436FA4B474AC58F848D0A1BB4F5D3A869ABA3B436FFEECF1EE2DBD41BFF9';
wwv_flow_imp.g_varchar2_table(70) := '873D1FCD6FFE4010FBFC0D0C4AE809B477B6E2FDBD5B3DB3123993D39198640E64AE2E7F2701D078B135DE1447760D1DBEB17A69B1FBD8EE602E3DBEF987FBE56F8AB0F8C1D0C7047A6CDD38F6CD3EDC69BC05BBDD8671597958346B39F2C717FA45F95F';
wwv_flow_imp.g_varchar2_table(71) := '47DFC3EDBA81F30E52B22CC8183F762CC460CA438BF7900068B154EEDA34FCED3F6FE6BD98961FDC77702C34FEC1A2F1D71378F4C1EF607AFE3D41975EE5F18F505D73D5E77E93D18C174AFF0E9684E411E95CAC3E8703553BDD7F375B4C183F45F9D38E';
wwv_flow_imp.g_varchar2_table(72) := '8276268A379200441166B493EA68EA46578BCD9D6C4EE6382C5FB02AA82C62A9F18F2502254BD663EAC4594131D9FED9FF82BD7F681075F0A175CB9EC694BCA2116934B536E0C3FD3BDC7F37181926146507958FDE6E2201D07089D55F6F85B37F6079DC';
wwv_flow_imp.g_varchar2_table(73) := '03F396227F5C7E406B4F5F3A863B5EDFFC397703800E3FE873B4844E5D3A8E9ABADB9E9F657EF30772CE5F4F60EDE227503469CE988F3A9D4E6CFDF4B77EEF79F8FE75983D65FE88DF5A3B1BF1C19715EEBFC7F240200940A05AA7D2EF2EA70B75575B3D';
wwv_flow_imp.g_varchar2_table(74) := 'B93FBC682DD253C7EE86367734E1F0E9039E67429D2A9439D5172E567F63028F2E7E02D3F3C716817777FD073ABA87065307F35FBFEA394CC82E18614E75DD25541EFDD4FD77B128286F5A56B8266BFA3912008D168FC3EE4443759BC7BAC7563E0593C9';
wwv_flow_imp.g_varchar2_table(75) := '30A6B51DDD6DD87F628FFB9E586CFC83CEFB1301774F600C11B87CEB3CF69EFE62281A1180820953F1F8D2EFFB657AE87C252E5C3DEBFE4DF482C64DA63180489A4AF0DBC322C8E58D032F66D96DE6960892D0CCA3FD76271AEF0A80D16042C9F2EF0414';
wwv_flow_imp.g_varchar2_table(76) := '00617C436B2D3A7BBB5038615AD05385272F1E436DFDD054A118F4125B7A2359DBAF34487F9F036B163F8119637C0E0881BCD3540D9BBD1779D993903FC609C6EF7EF91FE8E81CE831A4665B903E8E6601222953128010E9399D2ED47B7D023CB2A81869';
wwv_flow_imp.g_varchar2_table(77) := 'A9C14DFF8592D5F06EBF1E1AFFA07FE18840306CEA9A6FE19383EF796E151B8362F55011FA0408A646A8744FCDB7CD9E9CEF9FFD20264D18F9AD1A89697A6EFCA37E0E88BD03629D407EF87B07DEFBF2FFA2BD73E0F32B96BFFF857F240091B420859F6D';
wwv_flow_imp.g_varchar2_table(78) := 'BCD9867E9BD39D4BD1A4D99833636ED4728C85C63FE698C0A2C0B303FE60561EFF18D535573C3F654D4C45525A62D4B86B2D211200AD9588973D9D2DBDE86C1AD8039068B6E0E1C5C5484C887C49EAE96F8FE34EEDD0549F9EBAFDA315D788814100F38A';
wwv_flow_imp.g_varchar2_table(79) := 'EEC78AF96B832EE12F4F7E82ABB7BFF5DC9F986C768F85C4F24502A0E1D2758F035C6BF58C5C178C2FC47D731E400811B74678178B8DDFD313B039D07CBB7D28B210808CB42C142F7E12D9E9B9A39674535B2D769FFC0C1D5D43B32EA2EB2FBEFD8DC6B1';
wwv_flow_imp.g_varchar2_table(80) := '675E345C7D82328D0420284CEADDE4BD1A5058F1E03D2B909797179641B1DCF8BD4540C418743944B0F2A12B333D1B39E9E3312E330FD969E3DC3F34B737E07AED1534B6FA9E5F6830318C9F9209638069D7B00A41630F910068AC40869BE3727134DE68';
wwv_flow_imp.g_varchar2_table(81) := 'F3AC084C342562FE8C0790979B0743109177457A7D8E3E9CBB740A755E0775C642B77FB4A2133DA7D6DA4E9F5391832D66B1EC57CCF99BE2201C98604202106CCD50F1BEFE3E07C4AE40CF915A62114BEE54CC993E0F898909635A56D75C8BAA4BA7D0DF';
wwv_flow_imp.g_varchar2_table(82) := '3F144928961BBF378C9E8E3E743476C3E5F4ED0DF80326E2008A5D7FA999161862BCDBEFED3F09808A0D3B94AC7B3A6C68ABEBF679442C10CA4CCB4276460EB2D273909E92015B7F0FDA3A5BD1D2D18CD6D666F4DA7B7D9ED1D2DAFE50FC8FE4DEDE2E3B';
wwv_flow_imp.g_varchar2_table(83) := '6C9D7DE8EF73C2E97081BBB87B7DBF1042B1CF3F21D91CB3FBFD0371230108444843BF8B8A2CBAB6DE3D8150CC4BAC5E8907000007F2494441544C31233B3F2DA8433B424997EED52F0112009D959DF81C10D383DEC14103B92046B453B3939092610974';
wwv_flow_imp.g_varchar2_table(84) := '2BFD1E67044800745AE08E7EA73B48A8ADDBEE592CE4ED8A18CCB2A4260CFC4B197B9C40A708C8EC28102001880244B59310812C45DC00B185580C66194C86989FBF569B79ACE41F530260DDB3399339F8D026FA582925F28308284480F73B32AC4FFCA9';
wwv_flow_imp.g_varchar2_table(85) := '43A1E43DC94AD90D68FDECA57466368D8CFAA0B477943E11D029014B9231FD170F6DED54DA7C2902F0E6C197D36CBD4EC5D54C6958943E119045809B7AD2AC6BDEEF523A3F290260DDB321953992155733A56151FA444016019E9598625DFCFBA1536714';
wwv_flow_imp.g_varchar2_table(86) := 'CA588E009C782599B5F6F9AE9651C8214A9608C40281B4949EE49FAF78DF77B598028EC91180F31B12586DF2C8D8CF0A38444912815820C027F6245AE7BF3FB44E5C21A7E40800B71AD8AEEB031134E82202442020015E3CCD6865D681D8F30A5E520440';
wwv_flow_imp.g_varchar2_table(87) := 'D8BF65E7261B186237848B82854449C719018EBEF2D2ED529687CA1380CAB26A80F93FF02DCECA97DC25026313E037CA4B2AA6CAA0244F0076961D01634B6538457910015D13E07C5F7969C56A193EC81380CAB28F00F6940CA7280F22A06F02FCDDF292';
wwv_flow_imp.g_varchar2_table(88) := '8AE765F8204F007695FD069CFD428653940711D03501C6DF2C2FAE7855860FD204C0BA6BF3F38CF3776438457910013D13E08CBD602DDEF667193EC813802F36DFC30CFC1B194E511E4440CF04B88BCDB1AEDB7651860FF204805B0DA8BCDECF18623B9E';
wwv_flow_imp.g_varchar2_table(89) := 'B38C52A33C629600E7E841C9B434196B00044469022032DB5259761160E19F0D15B3C54E8E1181BB04383F5A5E5AB14C160FD902F067803D27CB39CA8708E88E00E76F959756FC5496DD5205C0BA73E34F1933FC4E9673940F11D01B01CE5D7F6F2DDDF1';
wwv_flow_imp.g_varchar2_table(90) := 'EFB2EC962B007B5E2A600EE34D20C893336451A07C8880260870CEB9A9C05ABAB54696395205C03D0EB0B3EC0C185B20CB41CA8708E88600E755E5A5150B65DA2B5F00684190CCF2A5BCF44440E202A0412CD205C05AB9793503DFA3A772215B89800C02';
wwv_flow_imp.g_varchar2_table(91) := '1C6CB9B564DB111979A926006F9D78C55CD76ABB4C3B03651633E5A575021CFC264C378BAC6BF63A64DA2ABD07E01E07A82CB302AC5CA6A3941711D03601BEA5BCA4C22ADB465504E0D7BB5F2C74BA4CD76936407671537E5A24C0C11D1CBC684BC98E9B';
wwv_flow_imp.g_varchar2_table(92) := 'B2ED534500EEF6023E07D83AD90E537E44407B04F8C7E525154FAB61976A024083816A1437E5A945021C6C8DB564DB5E356C534D00A817A04671539EDA23C0BF282FA9784C2DBB541580D7BFFCE102EE349E51CB79CA9708A84D8081DDF75AC9B6736AD9';
wwv_flow_imp.g_varchar2_table(93) := 'A1AA00DCED0550A830B54A9FF25599807ADFFE838EAB2E00D63D3F9C0187E134034B55B934287B22208F00E7DD06235BF0CB47B75F9597E9C89C5417006192B572E3CF180CFFAA2608CA9B08C824207BD7DF68BE694200DE7B6F83F14256D25E06F690CC';
wwv_flow_imp.g_varchar2_table(94) := '42A0BC88802A04380E95976ED7445DD78400B87B01F429A04A5DA44C2513D048D75F336300DEF8B7546EFA3EE7788FE2064AAE94949D14029CC3C5C07F505E5AF1A1940C83C844333D80415BCB2B37BE6A80E18D206CA75B8880AE0870B8FED15AB2E3B7';
wwv_flow_imp.g_varchar2_table(95) := '5A325A730220E06CA9DCB415C08FB4048A6C21021111E0FCDFCA4B2B7E16511A0A3CAC4901706F196EE9FB1B184A14F099922402720970FE212F99FE0359A1BE43714E9302E01E143CF14A325A6D3B18D833A13844F712016D11E01FF32CCB8BD6C5BFEF';
wwv_flow_imp.g_varchar2_table(96) := 'D1965D03D668560084719C836DD9B5F17506C37FD3223CB289088C4980E38DD74AB6FF0B63E05A25A56901188466ADDC54C638DF0AC68C5A054976118141029C733B33B097CB8BB7FF49EB5474210002E2EB5F6C5CCA0D6C3B9D2CA4F52A15F7F69DE3DC';
wwv_flow_imp.g_varchar2_table(97) := 'F5B2B574C7093D90D08D00B8C705F66CB63087EB5580FD3300B31E00938D7143A01F9CFF6642B6E5573F59FCFB7EBD78AD2B01F07C12EC2A9BC55CECBF8361BD5E40939DB14A401CE681BFC0ECFA27EB9AB7AFE8CD4B5D0AC020E4D7776E5AC98137C1B0';
wwv_flow_imp.g_varchar2_table(98) := '526FE0C95EFD13E0C05E03F8CF5F2BA938AD576F742D004383849B9731B8FE019C3D0B8644BD1606D9AD03021C7D60F88071FCEEB5D2ED877460F19826C68400788460CF0BE3E048D8CC0071BA6A91DE0B87ECD70E010E5CE31C6F31B37DAB75CD3B4DDA';
wwv_flow_imp.g_varchar2_table(99) := 'B12C324B624A00BC516CA9DCB88E837D9771B61E0C9323C3444FC725018E5B60F814CCF96179F1DB95B1C8206605C0BBB044EC4197D3B81E9C97306011184B89C5C2249F2224C07937074E3203767197E1136BE9B6988F5719170230BC5A5877BD381DDC';
wwv_flow_imp.g_varchar2_table(100) := 'B810DCB08031BE80735608865C06E4475885E8711D10E0400D381A18E33738675560AE2AA3C150A576782E35D0C5A5008C05DABA67B509986A02BA4D16078CDC6236F03E9301094603B7DB0C70180DFD8604E2A6466D0D90A7D965E730395D2CC1E282DD';
wwv_flow_imp.g_varchar2_table(101) := 'E962890E17B3F5BB6C263881140750ED907DF69E0631F998441559EB2544F61101050990002808979226025A274002A0F51222FB88808204480014844B491301AD132001D07A09917D4440410224000AC2A5A48980D609900068BD84C83E22A020011200';
wwv_flow_imp.g_varchar2_table(102) := '05E152D24440EB044800B45E42641F1150900009808270296922A0750224005A2F21B28F08284880044041B8943411D03A011200AD9710D9470414244002A0205C4A9A08689D000980D64B88EC23020A12200150102E254D04B44E800440EB2544F61101';
wwv_flow_imp.g_varchar2_table(103) := '050990002808979226025A274002A0F51222FB88808204480014844B491301AD132001D07A09917D4440410224000AC2A5A48980D609900068BD84C83E22A02001120005E152D24440EB044800B45E42641F115090C0FF0372BDF600D99BCEE400000000';
wwv_flow_imp.g_varchar2_table(104) := '49454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5147889489553996)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000000017352474200AECE1CE9000002D3494441545847ED95DD4FDA6014C69F520AAD54611487389429287E138C9A39E7D54C966CC9AEBCDFDFB2FF63174B76B96CBB';
wwv_flow_imp.g_varchar2_table(2) := '5DB664C966B2282E5321A2285F6E241A15C40245A8B44BBB88214E2961C9B2845E9F9EE7779EF3BECF4B3CFFF84CC63FFC881640CB819603FF8D03524582C097204B32F40612346B0041107F4C10B1748E7381002111A039DD8D29A339078E533C167C4F';
wwv_flow_imp.g_varchar2_table(3) := 'D1DDD98BD37C167B8711240B5BD0535705649EC684C78FD59D25D016FDDF0190651967BC887E6E0C3EF70C489D1ED1FD4D6CA557A0232F21943A314D82A119948C3CF414D91C40A52241A723AA764B920C1B7A313BFA506DFC66E505E88EDF532AE2B9B4';
wwv_flow_imp.g_varchar2_table(4) := '00F6165303751341DD15280D5DDC20F60B09184D1404FE0C73EEC7C8E633E8B23AF135F201045BBE14B7B6A9C05ABFBA008AE0C2C82208E8F03DB10496B2C03F700FE1E4067C9E19BCFFF61A2293473E23806D505C81AC0BA0586EA974637EE25175A8ED';
wwv_flow_imp.g_varchar2_table(5) := '1F4138AC4E98592BA2A93096773FC17CDBD4D0E417CDEA022885A5A2883BD42026BDF74119A82BEE0663ABD83D59036D326875BE5AA70940A9AE9C4B28E7255015060E9B133D9DFD70703DD5461BD100A2D9F586213403284AC55C09FDDC30BA38277E1E';
wwv_flow_imp.g_varchar2_table(6) := 'ED81AC50981A7A508558DF5D463C178291B9EAD275D668065052F02EE745A7C58ECD58107EEF34C2892038D60EFFC0EC25447405713EA8194213807213FA382F6C962E8476D6303EE8C7097F8C78664BCD87BE8EB11A888D58408530D037A7A0A65BA088';
wwv_flow_imp.g_varchar2_table(7) := 'F79A0760B77557C533A7C788A7C360DA8DEAE46785325CEC48CD3A02DB9F7120C640EA9B7C0BC8421B263C5358DB0E60D4E3C351F600C974046D1D74CD5A8BF9325CEDC3981E9AC7DB2FAFF0647611EF022FD16E659A8B62BDC062DC3DA936491DEE2199';
wwv_flow_imp.g_varchar2_table(8) := '89C064AE15BF50500EA9837163CA3B87482A84442EA4BE9C4D45B172F8AC941D208074E9E05AF10B919220A25C14D5F5D413D774061A4E96067FD0740B1AECD950790BA0E540CB815FF8D45170CE2124C90000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5146920721553995)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA000000017352474200AECE1CE90000200049444154785EEDBDF7775CD795EFB951858A000A99480498730E12458A942851C9B22DDBCF76B765BB5FBBA7EDEEE99979F3';
wwv_flow_imp.g_varchar2_table(2) := 'C3CCFC03F307BCB5E6CDACE9F57AFA75B7FDBA6DB76DCDB4931C949949316752CC09049151000A400105CC3B4553262954D50D75ABEEADF3396B7189364FD8FBB30F70BEF7DE73F629FBDFDFFDF319A14000021080000420A0158132048056F1C6590840';
wwv_flow_imp.g_varchar2_table(3) := '00021080409A0002808900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071190210800004208000600E4000021080000434248000D030E8B80C01084000021040003007200001084000021A12400068';
wwv_flow_imp.g_varchar2_table(4) := '18745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001084000020800E60004200001084040430208000D838ECB1080000420000104007300021080000420A021';
wwv_flow_imp.g_varchar2_table(5) := '0104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071190210800004208000600E4000021080000434248000D030E8B80C010840000210400030072000010840';
wwv_flow_imp.g_varchar2_table(6) := '00021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001084000020800E60004200001084040430208000D838ECB108000042000010400730002';
wwv_flow_imp.g_varchar2_table(7) := '1080000420A0210104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071190210800004208000600E4000021080000434248000D030E8B80C0108400002104000';
wwv_flow_imp.g_varchar2_table(8) := '3007200001084000021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001084000020800E60004200001084040430208000D838ECB1080000420';
wwv_flow_imp.g_varchar2_table(9) := '000104007300021080000420A0210104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071190210800004208000600E4000021080000434248000D030E8B80C01';
wwv_flow_imp.g_varchar2_table(10) := '084000021040003007200001084000021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001084000020800E60004200001084040430208000D83';
wwv_flow_imp.g_varchar2_table(11) := '8ECB1080000420000104007300021080000420A0210104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071190210800004208000600E40000210800004342480';
wwv_flow_imp.g_varchar2_table(12) := '00D030E8B80C01084000021040003007200001084000021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001084000020800E600042000010840';
wwv_flow_imp.g_varchar2_table(13) := '40430208000D838ECB1080000420000104007300021080000420A0210104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071190210800004208000600E400002';
wwv_flow_imp.g_varchar2_table(14) := '1080000434248000D030E8B80C01084000021040003007200001084000021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001084000020800E6';
wwv_flow_imp.g_varchar2_table(15) := '0004200001084040430208000D838ECB1080000420000104007300021080000420A0210104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D07119021080000420';
wwv_flow_imp.g_varchar2_table(16) := '8000600E4000021080000434248000D030E8B80C01084000021040003007200001084000021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC0108400002108080860410001A061D97210001';
wwv_flow_imp.g_varchar2_table(17) := '084000020800E60004200001084040430208000D838ECB1080000420000104007300021080000420A0210104808641C7650840000210800002803900010840000210D090000240C3A0E3320420000108400001C01C8000042000010868480001A061D071';
wwv_flow_imp.g_varchar2_table(18) := '190210800004208000600E4000021080000434248000D030E8B80C01084000021040003007200001084000021A1240006818745C8600042000010820009803108000042000010D092000340C3A2E430002108000041000CC010840000210808086041000';
wwv_flow_imp.g_varchar2_table(19) := '1A061D97210001084000020800E60004200001084040430208000D838ECB10800004200001040073000210808087094C2553323A382E138949494DA524140D4A755385F8FD3E0F7B85E985208000280465C6800004209067026AE11FEE4B486278E2333D';
wwv_flow_imp.g_varchar2_table(20) := 'FBCB7D523FB75A02417F9E47A5BB5222800028A568E20B042050F2041E2EFC63C3499991998CFEAA3700F5ED8880929F10361C4400D88047530840000285226074E17FD41E4440A1A2E3CD711000DE8C1B564300029A10B0B2F0230234991C36DD4400D8';
wwv_flow_imp.g_varchar2_table(21) := '044873084000024E10B0BBF023029C884A69F5890028AD78E20D0420E07102F95CF811011E9F0C0E9B8F00701830DD430002103042C0A9851F116084BE9E7510007AC61DAF45646A3225EA97AEFA939A9A96E9D48CCC4CCFC8F4F4237F4F4DCBF4F48CF8';
wwv_flow_imp.g_varchar2_table(22) := '7C3EF1F9CB1EFCF9C3DFCBD2FFDB27E5019FF8037E290FF8451DBFA240C00C816CC7F9CCF4130A846562723C67133606E644A44D05048036A1D6D7D1E9D4B424C7A764722225531353E9855FFD7D6626F3112AABB47CBE32F197FBC51FF04979D02FC148';
wwv_flow_imp.g_varchar2_table(23) := '4042D180A8FF9F02814709E463E12F9332993777812C6E5F9A16AA074EEC96F1A43111D038BF8664419A4F490480E613A054DD4F8E4DCA78625226462725393E597437434A085404255C119040A8BCE8F66040F108E46BE1EF689B9F5EF8A3A18A4F9D19';
wwv_flow_imp.g_varchar2_table(24) := '191F9103C7F7187A1310AE084A7D5BAC782018B9E8041000450F0106E48BC0D8F0848C8D24D38BBE7A8DEFD6A25EC13E1403E9B703A46C756BA8F26A57DE16FED60E59DCBE5CA2E13F2EFC8F1A3A32362CFB4FEC91E4E46733043EE950DBD286BCFA4867';
wwv_flow_imp.g_varchar2_table(25) := 'DE228000F056BCB0F60902EA757E62685C124313924AB977D1CF16B84855482A6B23120CF366A01427B85AF8E37D095102D54E696F9D274BB32CFC8FF63D3C16978F3E7E2FEB70656565D2BAA4DE8E49B4F538010480C703A8ABF9E3A349191D1897F144';
wwv_flow_imp.g_varchar2_table(26) := 'B26410A8CF0415B5118954064BC6279D1DC9DBC2DFD2214B3A964B45B8D230CE819101D977ECC3ACF595F0AC6BA932DC27154B8F0002A0F4625AD21EA9A7A8786F22BD91AF544B20582EB1C6A8A86FB414EF11C8C7713EB5B9AFB579AE2C9DB75C2AC3E6';
wwv_flow_imp.g_varchar2_table(27) := '17E94367F7494F5F77567873E6D5B01FC57BD32BAF162300F28A93CE9C22A09EF8D5CD676A37BF2E45BD11883556F069C02301CFD7C2DFD6D4268BE7AF902A0B0BBF42353832207B733CFDB301D02393CA613311000E03A67B7B042627A664A867347DD7';
wwv_flow_imp.g_varchar2_table(28) := 'B913A5A6AA5E62D1985457D64A2414957050FD094B28189670B04222A148FAFF9B9A9A94E45452A6D49FE9077F5767AEE3A383121F1D90E1D1B8A8EFAEEABF53A9FCDA1AA90C49AC219A3E5648711F0175FC6EE8FEC8ACD7F29AB1B6B5493DF12F93AA48';
wwv_flow_imp.g_varchar2_table(29) := 'B599669FA9CBD3BF2D7C5A35460068156EEF38AB7EA9C67B47657430F79966235E05FC0199D7B2501AAA9BA5A6AA566A2A1B24565163A4A9E93A7D435D72F3FE35E9ECB9259DBD774CB7CFD4A0A2262C55F551CE6EE78DA8FD8ED4C6D3BE3B715142D56A';
wwv_flow_imp.g_varchar2_table(30) := '6999D32A4BE7AD9058D4DEC2AFC637F2ED9FA77FAB912ABD760880D28BA9E73D524FFB035DC3E9EC7C764A241891F9AD4B647EF362696F5A68A72BCB6D53A929B9D37B436E755D93AB772F193A9A956D309550A8A6B98A8D82962392DF8683DD2396456A';
wwv_flow_imp.g_varchar2_table(31) := '7363AB2C9BBF5C62D1FC0951234FFF8D1D357C56CAEF34F06C6F0800CF86AEF40C4F3FF5F78CCAE890F5A7FEDA58BDCC9BB330BDF0CFA96D7515242506AE775D964F6E9D4DBF1D98B69189B0B22692DE28A88E72518A47A0EB5ABF69A1DADCD0224BE7AF';
wwv_flow_imp.g_varchar2_table(32) := '90EA3CBF81E2DB7FF1E681574746007835722566B77A85DA77376EFA97E9430C1D4D0B64F3F26DD250D3E2093289F151B978F3949CBF714AD4DFAD149537A0B6A52A7D0701A53804EE7ED26B78E0E6866659327F85D454D41A6E63A6224FFF6668515711';
wwv_flow_imp.g_varchar2_table(33) := '4000300F8A4E407D47EDB939687AF15747A5DA9BE6CBA6E55BA5B1C65D4FFB46A1CECC4CCBC55BA7E5D4E523121F1D32DAECD37AEA62A2DA964A8E0C9A26979F064604C09CFA2659A616FECABAFC0C3A4B2F3CFD3B86B6A43B4600947478BDE19CCA92A6';
wwv_flow_imp.g_varchar2_table(34) := '8EF8192F6532AFF9C1137F7D75B3F1666EAE393323573B2FCAE92B47A46730FBF9EDD9DC509904AB1B674F0DEB66B7BD6E5B2E01B07DD34EA97570E17FC8EFF0B9FDD2DD7B3F2B4EBEFD7B7DB6E5DF7E0440FE99D2A34902BD77864C1DF37BE5E92FC9FC';
wwv_flow_imp.g_varchar2_table(35) := '96252647F14EF52B77CECBA1F37B24313662CA68755CB0AED57CD218538350F93102B904C0179FFF778E13E3E9DF71C4253B0002A06443EB1DC7FAEF0D9BCA93EEF3F965E5FC35B279F90E090642DE71D484A52A97C0D18BFBE4DCB593929A369EF53018';
wwv_flow_imp.g_varchar2_table(36) := '0E487D5B15170C99606DA7AA1B0480916FFF64FDB313E5D26D8B0028DDD87AC6B3447C5C06BACC3DED2AE7C2C1886C5EF9ACACEC58F7DF76B394E66EF8C1E17ED977FA5DE9ECBD6D389E6A5360437BB5F8CB7D86DB50D11A81620B009EFEADC58D560F08';
wwv_flow_imp.g_varchar2_table(37) := '20009809452730333323835DD633A9A9A37FDBD7BE242DF5ED45F7C52903CE5D3F2E87CEEE36FC36405D395CDF5E2D01B2073A159274BFC5160087CFEE936E72FE3B1AE352EE1C0150CAD1F5986F2AEB9FBAE8677ADA5A02A005AD4B64EBAA9D5299878C';
wwv_flow_imp.g_varchar2_table(38) := '6A6E44D73BD425EF7EFC2B194E183B2DA04E08347420029C8C6531050059FF9C8CAC1E7D2300F488B367BC9C4E4DCB70DF583ABBDA8CCC98B6BBDC1F90358B36C8C6A5DBC4EF2F37DDDEED0D26A726E4A313BF93EB9D970D99AADE04281140AE0043B84C';
wwv_flow_imp.g_varchar2_table(39) := '572AA600E0E9DF74B868F00401040053C295042693A9F4052B1363D62ED689462AE599153B6471FB2A57FA67D7A86397F6C9B18B870C75A316FFC68E6A36061AA265AE52B10400DFFECDC589DAB313400030335C4D606C24994E0F3C35697C27FCA30E35';
wwv_flow_imp.g_varchar2_table(40) := 'D636CBF3EB5F91BAD81C57FB69C538954068DF897765DAC09B9240A83CBD3150DD2540C91F816209009EFEF317439D7B4200E81C7D8FF8AE36098E0C8CCB48BFDA1F60FEB380CA18B8A463853CBDE27989864B2B59CEADFB57E5BD23BF36740571281290';
wwv_flow_imp.g_varchar2_table(41) := 'FAB931EE0FC8E3BC2F8600E0E93F8F01D4BC2B0480E613C04BEEAB94C1F19E848CC5272CED0F08968764FDD2A764DDE2A7A5ACAC748EC8F50CDE93B70FBC65E8A641AE82CDEF8C2F8600E0E93FBF31D4B9370480CED1F7A8EFC9F12919EA1E95E4B8B5FD';
wwv_flow_imp.g_varchar2_table(42) := '0155D16AD9BE7657D1AE0876027BDFD07DF9D5BE9F4A726A2267F7B1FAA854D54773D6A3426E028516003CFDE78E09358C1340001867454D971148C42724DE3B6AFA12A1876ECC9D334FB6AE7A416A630D2EF3CC9A39F7FA6ECB6F0EBC95335780FA24A2';
wwv_flow_imp.g_varchar2_table(43) := '4E06A8DB0429F608145A0018C9F94FD63F7B31D5A9350240A76897A0AF6A4FC0C8C0988CF48F89DA2B60B6A8B4C22BE6AF96A7D26985C3669BBBAEFE8DAE2BF2DEE15FE4DC18983E1930AF864D813623584801C0D3BFCD60D1FC330410004C8A9220A04E';
wwv_flow_imp.g_varchar2_table(44) := '09A4F7078CE47E053E9BC32AADB0BA5678E5FC0D9EDF24A74E07EC39F14ECEB8565487A5A6A932673D2A6426504801C0D33F3331DF041000F9264A7F4525A0F2060CDD1F95C9E494253BD26985D7BC242D0DDE4E2BACEE0F387FFD544E06F56D31511B03';
wwv_flow_imp.g_varchar2_table(45) := '29D608144A00F0F46F2D3EB4CA4E0001C00C2949022A93E0705F42D4C9012B657ECB62D9BAFA05511B06BD586666A6E5FFFBE89FA52FDE93D57C952E78CE821A51190329E609144A00F0F46F3E36B4C84D0001909B11353C4AC06E5A61BFCF2F6B166D94';
wwv_flow_imp.g_varchar2_table(46) := '8DCBB6894A31ECB5329288CB5B1FFE20E7C980485548EA5AAABCE69E2BEC2D8400E0E9DF15A12E492310002519569C7A94C054322583DD233291B0766C50250FDAB2F23959E2C1B4C26A53E03B877F9E73423476D4702A2027A5CF56C825002C7469A909';
wwv_flow_imp.g_varchar2_table(47) := '3BFF2D61D3BE110240FB29A00F80F1D1643A7F80E5B4C2354DB27DDD4BD258D3E22968FB4FBF2BE772EC07088603E9FB0228E608B8410090DCC95CCCA8FD4702080066837604D4B141B53FC04A5A61516985E72E972DAB767A26ADB0DA0FF0AFEFFD1719';
wwv_flow_imp.g_varchar2_table(48) := '4EC4B3C65A7D06509F0328C6082841D977373B53633DD9ABC5D3BF3D7E3AB74600E81C7D8D7D579B03877B139218B2965638E00FC8FA654FCBBA454F8BCA25E0F672B3EB8AFC3EC7A700951B60CEFC1ACF1F832C442CD4E724B5F85BC93D914FFB78FACF';
wwv_flow_imp.g_varchar2_table(49) := '274DFDFA4200E817733C7E84C0E4C4940CDEB79756F8D9352F4A47F322D7737DFBE04FE56EF7ADAC76C61A2AA4AA2EE27A5F8A69A05B167FC580A7FF62CE04EF8F8D00F07E0CF1200F04C6862764A8C77A5AE1B6C60ED9B6FA4557A7151E1E1D909FBCF7';
wwv_flow_imp.g_varchar2_table(50) := '4F322D998F46AAEB829B16D6912130C39C72D3E21FA90C495D2BA737F2F0E3AF6D1708006D438FE34F1250AF7387FB1FEC0FB05A562F5C2F5B56EE14BFDF9D79F60F9DFB504E5F3996D5BD9A39955251E3FDB4C8566398A99D5BBEF92BFBD2A99C3BAAC5';
wwv_flow_imp.g_varchar2_table(51) := '47FE867C8759ABFE10005A851B678D10484D4DA7DF06A8B702564A652426BB36BF2E4D7573AD3477B44D7272427EF4CEDF49722A99719C40A83CFD6A99F24702EAC9BFF7CE50D191F8CB7D128C04D2B7390682EEDF7B5274601890950002800902814CAF';
wwv_flow_imp.g_varchar2_table(52) := '7B555AE1EE5151FB04CC169538E8CBCFBD2975B139669B3A5EFFC0D90FE4ECD5E359C76968AF9650C47BC98F9C8067E6B5BFCAAC583F37464E052702419F79278000C83B523A2C35022AAD70BC571D1B349756381AA994AFEDFCF7120E465D8564746C58';
wwv_flow_imp.g_varchar2_table(53) := '7EF8CEDF65B5295A15925AB2038A99D7FE6AFF44FD5CAE5976D564C718DE00300720609780CA19A0F606283160E6E8D782D6C5F2F2535FB63B7CDEDB7F78FC6DB97CFB42C67ECBA44C9A17D56AFD8D9927FFBC4F3B3A741901DE00B82C2098E36E022AAD';
wwv_flow_imp.g_varchar2_table(54) := 'B0DA1FA09E0C8D9637767C439A5DB61F6020DE2B3FFBF0FB595DD0F948208BBFD1D94D3D2F13400078397AD85E34026A8118BC3F6228ADF0B28E55F2FC86CF15CDD64C03FF72EF8FA4ABBF33A35D8160793A31906E85C55FB788EBEB2F0240DFD8E3791E';
wwv_flow_imp.g_varchar2_table(55) := '08A86383F1DED1AC3D050321F9CEEBFF210FA3E5B78BF3374EC8BE53EF67EDB479619DA89DE7BA14BEF9EB1269FC54041000CC0308D824A0EE16509F05B2956FECFAAEC42ADDF5343D3935213F78FBFFCE9A1848A79C002CFE367F1068EE39020800CF85';
wwv_flow_imp.g_varchar2_table(56) := '0C83DD48A0FBC6A04C26331F177C65CB97657EF362D799FEFBC3FF2637BBAE66B44B975CF32CFEAE9B9A18540002088002406688D227D0DF392C6323991307BDB0E973B264EE2AD781B8D67951DE3BF2EB8C76A9A36D2D8BEB5D67773E0D32BDF8B7C5D2';
wwv_flow_imp.g_varchar2_table(57) := 'C9782810F03A010480D72388FDAE2070FFFA40D60D81AF6DFDB274CC71DF1B80E99994FCE3AFFE934CCF64CE7150DF1613F526A0148BB90D7F65A258B0F897E24CD0D32704809E71C7EB3C1230F204F98D57FE526291DA3C8E9ABFAE7EB1F78772BFFF5E';
wwv_flow_imp.g_varchar2_table(58) := 'C60E2B6B22523DA7227F03BAA427167F970402338A4600015034F4DE1B38119F9089D1A494F9CBD26962235521EF39E180C5B9BEFF57442AE45BAFFC8D0323E7A7CBC3E777CBA9CB473276160C974B6387BB3630DAF59CC5DF2E41DA97020104402944D1';
wwv_flow_imp.g_varchar2_table(59) := '611F5416BCFECEB8A85F9A8F167523997A322CD5D7C346B01A3901B066C906D9BA729791EE8A52E76EF70D79FBE05B19C72E2B2B93D625A5B30F80C5BF28D38C415D480001E0C2A0B8CDA481AE1149C4C7339A158A06441D172BD7EC76B2E9D4B4A86FFF';
wwv_flow_imp.g_varchar2_table(60) := '4A20652ABEB232F9C6CBDF137543A05BCBCCCCB4FCE3AFFF93A4A653194D6C9A5F5B12F165F177EB2CC4AE621040001483BA87C6548BDCBDABFD862C56DF8AAB1AA2A2768EEB5006BB47D27703642B6EBD0BE0499B7FB9EF47D2D597392B605D6B4C2295';
wwv_flow_imp.g_varchar2_table(61) := 'DEDE08C8E2AFC34F253E9A21800030434BC3BAC9B149E9B96DFC1E74BFDF97160115D5E192A635994C49CF8D419991CC4FFF7E9F5FBEF1D25F4A858B9FFE1F0669DF9977E5FCB553196316AB8FA6EFA0F76A61F1F76AE4B0DB4902080027E99640DF6AE3';
wwv_flow_imp.g_varchar2_table(62) := 'DF40D7B0694F02A1F2F4FE8052BD53BEF7F6904C8C3DBE27E24948EB963C255B563E6F9A5D311A9CB976540E9EF928E3D06AC3679D47AF0766F12FC68C624C2F10400078214A45B4515D811BEF4B58B6402D1CD58D1525954F7E6C2499DE1499AD444251';
wwv_flow_imp.g_varchar2_table(63) := 'F9E6CB7F257E7FB96576856C78EBFE15F9DDA19F671CD2AB1703B1F81772163196D7082000BC16B102DBAB6EBC1B1DCAFE9D3B97496A1779555D442AEB22A2FEEEE532333323EAD8DFD464E60D73CABF9D1B5E95A51D6B3CE3EAD048BFFCE4FD7FCC68AF';
wwv_flow_imp.g_varchar2_table(64) := '173302B2F87B66FA6168910820008A04DE2BC3F6DE19FACCF13FABB6AB6383B186A8A7F30718B9FDAFB1668E7CE5F97F6F15D3A7EDC6936372ABEBAA4CA69232AF69B154469D3D49F0F7BFF88F59F734B42D6DB0ED53A13A60F12F1469C6F13201048097';
wwv_flow_imp.g_varchar2_table(65) := 'A35700DB7325B9B16282DA1750DD5429018F1D1B4CA5A6A53BC7B1BF3229932F3FFFA634D6B45A41F3699BFE788FFC62CF8F6432F5C77D060B5A97C8B6D52F4A45A4CA56DF991AFFF3EFFE56C626327FEE695954273EBFFBAF0666F177647AD069091240';
wwv_flow_imp.g_varchar2_table(66) := '00946050F3E952AE1CF7017FE0B145CACCD8EAA4803A31A04E0E78A118F91CB268EE72D9B5E90BB6DC999C4ACA5B1FFE4086139F3D7D51EE0FC8BAA59B65D3D2676D8D315BE37F7DEFEF253E9AF9C447D3825A516F71DC5C58FCDD1C1D6C731B010480DB';
wwv_flow_imp.g_varchar2_table(67) := '22E2327BBAAEF68B7AF2CD54BEFEE277E4FC8D1372FEDAE9ACAF8F33B5F7F97C52551F91CADA88CB3C7FDC9CC98929E9B93994D547B5387FE3A5EF4A346C2F6FFEB9EBC765FFE90FB2F2A88AC664FBDA97A4BD6961DEB8BDF5E1F7A53FDE9BB1BF39F36A';
wwv_flow_imp.g_varchar2_table(68) := '449DEE706B61F1776B64B0CBAD0410006E8D8C4BECBA77A52F6BA6BBEF7CFE7F926079580686FB64FFE9F7A4B3F7B625CBD593654D53A5A8AC826E2C3DB78624399EFDD8DFA6E55B65D332FB4FE6BF3EF013E9EC31C6B1A369415A085446AB6D63FBE5DE';
wwv_flow_imp.g_varchar2_table(69) := '1F49577FE664400DEDD5AE3DD6C9E26F3BFC74A021010480864137E3F2DD4F323F11AAEFDD7FF185FF59D493EFC372E3DE2772F0ECEE595F5F1B1957DD2BA0F207B8E955F3D8F084F4DFCB9E0BA1225229DF7CF9AFF372CAE197FB7E2C5D7D778DE04AD7';
wwv_flow_imp.g_varchar2_table(70) := 'F1895FD62EDD244FAF78CE709BD92AFEF6E05B72BBFB46C63EDC7A2D308BBFADB0D358630208008D839FCB7575E4ADF3725FC66AEA48DFF7DEF85F67FDF713970FCAC94B1F5BDE1FF0E0D860F1D30A2B066A1F446A2AF3671005E0C5CD9F97C56D2B7221';
wwv_flow_imp.g_varchar2_table(71) := '35F4EF576E9F930F8EFFD650DD472B5545ABE5D52D6F485DACC9745BD5E0DD23BF90EB9D9733B6AD6DAE9268CC5D3740B2F85B0A358D209026800060226425D0F9495FD6EFDE7FF5A5FF2D63FBD1F111397CEE23B97AE792A5FD016A7360AC312AD158F1';
wwv_flow_imp.g_varchar2_table(72) := 'D20A1B4984D454DB225F7AEE5B799D491F5FD823273FF9D8749FC14048DE7CF9BB120A98DF53F1C1D15FCB95BB17B30880CAA2C6E249C358FC4D4F0F1A40E03102080026445602F7AEF4CBF474E6A75FF5062057729F9EC14ED977EA3DE919ECB6445BDD';
wwv_flow_imp.g_varchar2_table(73) := '47AFB209062385DD1FA09EFABB6F64BFED4F7D06F9EA0BDFB6FCD49D0DC8953BE7E5F0F9BD323A662E15F3D6353B65CDC2CDA6597F70EC5772E5CE254F0800167FD3E1A501043E430001C0A4C84A20D731C0EF7EF17F11B593DF48B974EBB47C7C7E5FD6';
wwv_flow_imp.g_varchar2_table(74) := 'B3E699FA510B6DA42A28B102A6151EB8372C89E189ACAE2D9BB74A9E5FFF3923EE5BAE73FCD2013975F988E1CF295B56ED90758BB7981ECF2B0280C5DF74686900815909200098185909F4DC1A94E4F854C63A7FF6DAFF202AEFBDD132393521472F1D90';
wwv_flow_imp.g_varchar2_table(75) := 'F3D74E66BD7F3E537F2A25ADDA1B50591BCEF9E6C1A84DB3D533720BA2CA81F0E62BDF9370D0B8FF566D529F538E5CD823576E5F90E999CC3710AAFEFFE4C5EF484D95F9AC7D5EF804C0E26F7506D10E029F25800060566425902B15F0D75FF88ED4C6CC';
wwv_flow_imp.g_varchar2_table(76) := '2F36F1D1413970E67DB975FFBAA508A4D30A37563876477DF7CD415167FFB395A7576E97F54B9EB164BFD5462A43E0C1B31FCADD9E5BB376D1D2D0265F7CF64D4BDD7F70ECD772E58E7BF700B0F85B0A2B8D209091000280C99195803AFEA68EC1652A5F';
wwv_flow_imp.g_varchar2_table(77) := 'D8F675696D9C6799E2DD9E1BB2EFF4FB32343260A90F27D20A27E2E332D03592D51E9588E7CD97FFCA92CDF96874B3EB8A7C7C61AF0CC4FF784A231AAA90AFECFC33A908575A1AC2CD9F0058FC2D85944610C84A0001C004C94A2057FADB5D9B3E2F8BE6';
wwv_flow_imp.g_varchar2_table(78) := 'DA3FFE76EAF2C772E293C3929CCAFECD7D3663D5FE80684D4862F551DBB9EAA7A767D2F9FEB3653F5436BCB2E54B32BF7949D1674F57DF6DB9D77F47C2C188B4D6774875659D659BDC2A0058FC2D8794861040003007AC1388F78E8ABA012F53B1BAE16C';
wwv_flow_imp.g_varchar2_table(79) := 'B6FEC62646E5F0F9DDF2C9ADF3960C569B11D56D831535D68F0DC6FB12A28EFE652BAD8D73E50BDBBE61C9C6471B750F74CAE5DBE764381197F6A605B2B47DB504CA83B6FBB5DAC1FB477F2557EFBAEB14008BBFD568D20E02B909F006203723AD6B8C0E';
wwv_flow_imp.g_varchar2_table(80) := '8ECB6077E6D7E14BE7AE949D9B5ECF2BA3FE78B7EC3EF98EF40C7459EA37102C97EAA60AD3696BA72653A26E3F54C97F32155F994FBEFAC29F4B6D55BD25DB1E36EA1BBA2F3FDFF3A3C73642AA33FC1B966C91B58B374B5999B19315B68C78A2B1DB3601';
wwv_flow_imp.g_varchar2_table(81) := 'B2F8E733BAF40581CF124000302BB212C8B51BBEB1BA59BEB2F3DB8E50544FC7872FEC95C458F6EFF199068F5486D289848CA615EEEF1C96B191EC9F20562E5827DBD7BE6CDBDF1FBEF37719CFF7AB8C7ECFAC7E4E16B42CB33D8E990EDCB40990C5DF4C';
wwv_flow_imp.g_varchar2_table(82) := 'E4A80B016B041000D6B869D32A573AE0803F247FF185FFE0180F35FED18B7BE5D427C7645A5296C631925678626C527A6F67BE0A570D1C0A86E5CD97BE27EA49DD4E51097E3E38F69B9C5D34D7B5CAB6B52F4A437573CEBAF9A8F0E1F1B7E5F2ED0B19BB';
wwv_flow_imp.g_varchar2_table(83) := '529735A92B9C9D2E6AF157A74F8C14752C54DD5150E82451466CA30E04DC4E0001E0F608B9C0BE5C47E2DEDCF53DADC726290000200049444154A9AAB47F1B5D365747124372F0DC475973D5676B9F2BADB07AF53F99CC7EECEF99D5CFCBDA454FD98EC8';
wwv_flow_imp.g_varchar2_table(84) := 'EE93BF954B37CF19EE67F1DCE5B265C57352118D196E63A5E2C1B31FC899ABC733368D35548812534E16167F27E9D237041E2780006046E424A08EC4A9A37199CA2B9BBF24F3DB0AB323BEB3E7A6EC3BF39E0C0E5B3B36180C07A4BA31FAD813A3918C7F';
wwv_flow_imp.g_varchar2_table(85) := '3555B5F2272FFE654E56462AE45A6867EBA3DC5F2EEB963C9597EB8633D978F2F2A174A6C64CA5B22692BEA9D1A9C26B7FA7C8D22F04662780006066E42430323026433DA319EBAD5BFCB46C5965EF2ADA9C463C51E1CCB5A372FCE2219998CC2C4CB2F5';
wwv_flow_imp.g_varchar2_table(86) := 'A9EE17102993A9642AEB5D070FFBF8FCB6AF495BE37CB366CE5A5F65F5FBD907FF24C949F3471E9BEBDBE48DEDD612FDE432FE935B67E4A313BFCF582D521592BA96AA5CDD58FA77167F4BD86804015B041000B6F0E9D138D7F77127370266233C9E1C93';
wwv_flow_imp.g_varchar2_table(87) := '2317F6CAC51B672CDD3668347AED4DF3E573CF7CCD687543F5D4278D0F8EBD2D5DFD9D86EA3F5AE9D9B52FCAAA051B4DB7CBD5E0F6FDABF2DB43FF96B15A281A9086B9F9FFD4C3E29F2B32FC3B049C21800070866B49F5AA92E3DCBBF2C78C73B339F7E7';
wwv_flow_imp.g_varchar2_table(88) := 'AFFD8F120A39FB7D381354951E576513ECEABB9377EE3EF1CBD777FDB9AD043BD98CB27241D28AF96B65C7BA57F2EE6B7FFCBEBCF5E13F67EC571DAF9C33BF26AFE3F2CD3FAF38E90C02A60820004CE1D2B772AE5B0177AEFF9C2C9DB7AAA880AE755E94';
wwv_flow_imp.g_varchar2_table(89) := 'C3E7F6A413EBE4AB6C59B943D62D317FB39E99F1D50549472EEE97B35936E03DDADFA6E55B1DD90B909818917FF9DD7FCE68BACAB8D8BCB84ED4CEFB7C149EFCF341913E20609D0002C03A3BAD5AE64A09BCB065B9BCF4F4175CC1E4D8A5FD72EAF25199';
wwv_flow_imp.g_varchar2_table(90) := '4A4DDAB2A7B5B15DBEB0ED4F6DF561A6F140BC57F69E7E2FEB9B0CB508BFF9F277A5329AFF57F1CAD67FF9FDDF4A623C7326C4DAE62A89C6EC1D8354E3B0F89B9919D4858033041000CE702DB95EC74793D27737F39375D01F923F7BED6FC45FAE36D715';
wwv_flow_imp.g_varchar2_table(91) := 'BF8C8E0DA76FCDBBDE79D9D2FE80B6391DF2B92D5F159FCF5F7067AEDCBD2087CEED9E3501D29A459B64EBEA171CB329572E807C6C0464F1772C7C740C0153041000A670E95D59ED0350FB0132951737BE2E8BDB57BA0AD2BDBEDB6921D03BD86DC8AECA';
wwv_flow_imp.g_varchar2_table(92) := '484C362D7F469675AC3554DFA94A0F1320A90D8E63C90777312C685D2A2F3FF5865343A6FBBDDA7941DE3FF276C631CACACAA47589F534C82CFE8E868FCE21608A0002C0142EBD2BE7CA07D052D72E5FDC51B857E666A2A1F2079CBC7244EE74DFF84C33';
wwv_flow_imp.g_varchar2_table(93) := '957AB7A9AE397DABE1BCA6C566BACD5977722A2943237DD250D392B36EA60A7D435D5215ADB59D81D08801CADE7F7AFBFFCC5AD56A4640167F2311A00E040A4700015038D69E1F29D76700E5E09FBEF897525D55EB6A5F874707652C9910757BA0936976';
wwv_flow_imp.g_varchar2_table(94) := 'F79E7A472EDC389D66A1D2072F695F2E9B976D9750B038A7258C06E597FB7E245D7D998F27FACB7DD2B4A056D4DB00A385C5DF2829EA41A0700410008563EDF991D46BE9AEABFD593F03AC59B049B6AE75EE1BB557209EBAF271FA44C29345DD27B079F9';
wwv_flow_imp.g_varchar2_table(95) := '3659397F83A905B4907E9FB87C508E9CDF9F75C8EAC60AA9AC35266458FC0B193DC6828071020800E3ACA82922B9D2E686CAC3F2AD57FF5ACACB03DAF29A4A25E507BFFD5B49A532DF2D50176B9067D7EE9296FA76D7711A4AF4CACFDEFF4156A1A7DE9E';
wwv_flow_imp.g_varchar2_table(96) := '342DACCD792490C5DF75E1C520087C4A0001C064304520575640D5994A0BACD203EB5A2EDC3C297B4FBE67C87D75D1CF33AB5E9068D8B91CFB860C79A2D2EF8EFD4C6EDDB999B569557D5462F5D18C7558FCAD90A70D040A4700015038D6253352AEDB01';
wwv_flow_imp.g_varchar2_table(97) := '23C1887CF395BF16BFDF1D47020B0DFED8A57D72ECE221C3C306CB83B271D933B266D153AEF92C101FEB979FBEF7FDACF724A83D000DEDD5F2E05E85C70B8BBFE1F053110245238000281A7AEF0E3C363C21FDF786B33AF0F4CA1DB2DEE10C7A6E25982B';
wwv_flow_imp.g_varchar2_table(98) := 'A56E26BB6B63F5F2D2A62F4A6DACC115AEED3BF77B397FE54C565BD435CB8DF36A446D0C7C5858FC5D113E8C80404E0208809C88A8301B81AE6BFD929A9ACE0827128CFEE12D40E113E9B821624636D2CD66A7BA7BE0DFBDF02DA98BCD29BA1BE3C951F9';
wwv_flow_imp.g_varchar2_table(99) := 'D7F7FF4192C964565BD41D010D1DD5E9FD002CFE450F1B0640C0300104806154547C9440AE2B8255DDB58B36CB33AB776A0B4E5DF473F0EC6ED3D7FE2E6A5B2ABB363B9BF0C768504E5C392847CE653F11A0FA0A5704A5A2262CFD9DC3A24E8BE42A4A2C';
wwv_flow_imp.g_varchar2_table(100) := 'D4B7C52418D177B3682E46FC3B049C268000709A7089F6AF3202DEBF96FD48A0DFE797AFEEFC33A9A972C72BED6284425D59ACF6045CB87156A6A753864C686D68972F3CEB8E844A3333D3F28B7D3F96EEFE7B866C375289C5DF0825EA40C079020800E7';
wwv_flow_imp.g_varchar2_table(101) := '1997EC08F1DE5119EE7F90A636539953DB2C5F7EEEDB25CBC0A8634323FDE994C4B7EE5FCFD964DDE2CDB265957BDE9C4C4C8EC9BFEDFE17898F0EE5B43D570516FF5C84F87708148E0002A070AC4B6EA4E9D4B4DCBF3E9875A7B8727ADB9A1764F5C24D';
wwv_flow_imp.g_varchar2_table(102) := '25E7BF15873A7B6FC981331F487FBC77D6E6017F50FEE4A5FF4E2AC29556BA77ACCDD068BFFC7CCF0F65223961790C167FCBE8680801470820001CC1AA4FA7A343E3A2AE0ACE5682FEA07CEDC5EF486534A60F986C9ECECCC8A5DB67E4C885FD92181FFD';
wwv_flow_imp.g_varchar2_table(103) := 'B4A6AFAC4C5EDDF215696F5AE84A4EF7FA6FCB6FF6BF2529839F321E7582C5DF9521C528CD092000349F00F970BFE7D6A024C73367BD536334D7B5CA1B3BBE998FE14AAA0FB551F066D735090723B2A86D99B435CE77B57FCADEDD27DE3165238BBF295C';
wwv_flow_imp.g_varchar2_table(104) := '548640C10820000A86BA74079A9C9812951C285759BF74B33CBDC23DDFB673D9CBBFCF4EC0EC1147952C28C46E7FA613045C470001E0BA9078D3A0A1EE511919CCBE2150658E7BE5E937645EF3126F3A89D59F123879F9B07C7C7EAF2122EA88A03AF247';
wwv_flow_imp.g_varchar2_table(105) := '810004DC450001E0AE7878D61A752CB0FBFA80A45299930329E754DADBAFECFCB65457D479D6570C7F400011C04C8080B7092000BC1D3F57593F3E9A94FEBBC33223D913C1C42AAAE52BCF7F5B420163D7C9BACA498C798CC0F1CBFBE5E8F98386A8F026';
wwv_flow_imp.g_varchar2_table(106) := 'C010262A41A0600410000543ADC740F1BE840CF725723ADB50DB285FDAFE4DF1FBC804971396CB2B1CBBB45F8E5D342602225521A96BA972B9479807013D082000F4887341BDECBD3394CE099FABB436CF95CF3DF535F1FBF4BC3530171F2FFD3B22C04B';
wwv_flow_imp.g_varchar2_table(107) := 'D1C256083C2080006026E49D804A10D47D6330E77E0035F0DCE67679EDA9AF89CFA7E7A54179875FC40E11014584CFD010B040000160011A4D7213488E4D4AEFED78CEFD006911D0344F5EDFF2B5FF2647CB72774C0D57134004B83A3C180781C7082000';
wwv_flow_imp.g_varchar2_table(108) := '98108E11181D1C97C1EEEC59021F0EDEDAD82EAF6DF98A94FB838ED943C785218008280C674681805D020800BB04699F9580DA10A836061A297535B5F2FA337F22D1109BC48CF072731D44809BA3836D1078400001C04C709C809124410F8D8846A2F2CA';
wwv_flow_imp.g_varchar2_table(109) := '962FCB9CEA56C7ED6200670920029CE54BEF10B04B0001609720ED0D1118E81A91447CDC505DBFCF2F3B36EC92A573D71AAA4F25F7124004B83736580601040073A06004FA3B87656CC4D875B26552268B3A96CAF6352F4BB03C5C301B1928FF041001F9';
wwv_flow_imp.g_varchar2_table(110) := '674A8F10C8070104403E28D287610266DE04A84E2B2A2A64E78657A5ADDE9D57E41A765CF38A8800CD2700EEBB920002C09561296DA3CC6C0C5424D425428BDA791BE0F5598108F07A04B1BFD40820004A2DA21EF127119F90C1AE114379021EBA140E45';
wwv_flow_imp.g_varchar2_table(111) := '64D3CA2DB262EE0612077924CE4F9A8908F068E030BB240920004A32ACDE704AA50BEEEF8C8BBA49D04C89C5AA64D3F26DB2B879959495F9CC34A5AE0B0820025C10044C8000C7009903C52630994C49DFED214369839FB4B5B6A656362FDF260BE62C27';
wwv_flow_imp.g_varchar2_table(112) := '8B60B10369727C4480496054878003047803E00054BA344720959A4E7F0E50D7095B290DB50DB27AF14659D8B442CAFDDC2E68856131DA1CBDB84F8E5F3A6468686E113484894A1030450001600A17959D24A0F204A8A441663F093CB4291C09C9C2B6A5';
wwv_flow_imp.g_varchar2_table(113) := 'B262DE3AA9AF6C76D254FACE1301DE04E40924DD40C002010480056834718EC0D4644A06EE8D48723CF775C299AC50A7066A6BEA6479C76A59D2B65A4281887306D3B36D028800DB08E90002960820002C61A391D3044606C624DE9B909919731B049FB4';
wwv_flow_imp.g_varchar2_table(114) := 'CBEFF7497D7593B435B64B5BE33C69AE9DCB0902A78367A17F448005683481804D0208009B0069EE1C01F536408980B16163D9038D58E2F797CB9CBA66A9AF6E949A8A5AA9A9AA97DACA0689842A8C34A78E83048E5CD82B273E396C6804F60418C24425';
wwv_flow_imp.g_varchar2_table(115) := '08642580006082B89E40727C4AE23DA3323166FDB3402E2783E5218955D4482818122512CA7D01292F2F9740F983BFFB7C3E099407D39B0C03E581F47FCBCB031209462556512BE1209F19723136F2EF472EEC91139F7C6CA4AA44AB4252DBC2CD918660';
wwv_flow_imp.g_varchar2_table(116) := '510902B3104000302D3C43606C2429C3BD09994C4EB9CEE6803F20951531A98AC4A4AA22264D35AD32B76981848351D7D9EA76837813E0F608615FA9104000944A2435F2431D171C1D181795486846ECED1170129BBAD0A836562FAD8D1DD2DE385F5A1B';
wwv_flow_imp.g_varchar2_table(117) := '3AD26F1728B9097C7C7E8F9CBCCC9B80DCA4A80101EB041000D6D9D1B2C804A69229191D1C4F5F336CF5E860215D509F0DDAE674C8A296A532AF65B104CA43851CDE73631D3CFB819CB97ADC90DD7C0E3084894A10788C00028009E179026AF11F8B4F88';
wwv_flow_imp.g_varchar2_table(118) := '3A39A0360E7AA1F8C42FAD73DA65E9DC15B2B87D95174C2E8A8D87CF7D24A7AE1C35343622C010262A41E05302080026434911501B06D52782F191A44C4EB86FAFC06CB0A3A10A59B7E42959397F3D9F086601C49B8092FA11C51917114000B828189892';
wwv_flow_imp.g_varchar2_table(119) := '5F02EA6D8012024A104C8E4FB9FE338112026B976C96D50B3692ABE089A970E8DC0772FA0A9F03F2FB13426FBA134000E83E0334F25F0982C909F5672A2D08D47F5353D3AE235011A992ADAB9F9785ADCB5D675B310DE24D4031E9337629124000946254';
wwv_flow_imp.g_varchar2_table(120) := 'F1C914012502A653EACFCCA7FF553907F29980C894417FA8DCDAD02EDBD7BE2C355575569A97641B4440498615A78A4400015024F00CEB5E026A1F41DF9DB84C4FE77E3B100E8665CDB2F5329288CBC0D080F40DF6CAE454FE1216A9CD822B17AD93A796';
wwv_flow_imp.g_varchar2_table(121) := '3FCBA9813F4C193E07B8F76707CBBC450001E0AD7861ADC304CC2EFE5B373C2795E1CA4FAD525909C626466570644006E27D32181F90C1A141999EC92D26B2B95619A992979F7E431A6B5A1C26E08DEE7913E08D3861A5BB092000DC1D1FAC2B2001B527';
wwv_flow_imp.g_varchar2_table(122) := 'A0F7B6F127FF2717FF4CA64EA626A5B3F78EDCB87B4DE2C343963DF2F9FCB279F95659BF788B485999E57E4AA52122A05422891FC5228000281679C6751501A716FF279D1C1CE9979B5D37E5EEBD5B929AB696B3A0B561AEBCF4D41BA41916114480AB7E';
wwv_flow_imp.g_varchar2_table(123) := '8C30C6630410001E0B18E6E69F40A116FF472D9F4C25E56ECF5DB979F7AAC447E2A69D8A84A2B26BD3E7A5B5719EE9B6A5D60011506A11C59F42114000148A34E3B892403116FF2741DCEFEF9433974FC9D8F89829463E2993E737BE2A4BDA579B6A578A';
wwv_flow_imp.g_varchar2_table(124) := '951101A518557C729A0002C069C2F4EF5A026E58FC1FC2999A9E926B773E91CB373F3174FAE0613B75E1D0B3EB76A5B308EA5E1001BACF00FC374B0001609618F54B82809B16FF4781262646E5CC9593D2DD7BDF30672502B6AE7941562FDC68B84DA956';
wwv_flow_imp.g_varchar2_table(125) := '4404946A64F1CB0902080027A8D2A7AB09B875F17F145AF760979CF9E49424C6460DB3DCBC629B6C5CBACD70FD52AD880828D5C8E257BE092000F24D94FE5C4DC00B8BFFA39F054E5C3C225D3DF70C3345043C408508303C65A8A831010480C6C1D7CD75';
wwv_flow_imp.g_varchar2_table(126) := '2F2DFE0F63A3120B5DBE755E2E5DBF68385C88004480E1C94245AD092000B40EBF3ECE7B71F17F343A5DFD9D72FCDC11C3B903100188007D7EBAF1D42A0104805572B4F30C01AF2FFE0F41C7C786E4F0C9FD329E1C37C41E118008303451A8A42D010480';
wwv_flow_imp.g_varchar2_table(127) := 'B6A1D7C3F15259FC1F466B7C725C8E9C3D98BE63C048410420028CCC13EAE8490001A067DCB5F0DAFCE2BF432AC355AE67A3F6059CBCF8B1DCB97FC790AD9B976F938DCB381D606A63602C2CB5CD7FBCE4C910682A41C0630410001E0B18E61A23607EF1';
wwv_flow_imp.g_varchar2_table(128) := '7FFC563F63A314AFD6B4CCC8C94B47E56ED76D4346F026C0C29B004480A1B94525EF124000783776589E8140A92FFE0FDD5622E0F8858FE55EF75D43730111F000D3DE53EFC8851BA70D318B22020C71A29237092000BC1937ACD67CF17FE8FE8CCCC831';
wwv_flow_imp.g_varchar2_table(129) := '4480E99F0744806964342841020880120CAAAE2EE9F2E4FF647C1101D6663C22C01A375A950E010440E9C4526B4FCC2DFE21D9BAE179A90C177693D7F0785C7C657EA908553812AB63173F964EA31B03491BCCE7004766219D7A890002C04BD1C2D65909';
wwv_flow_imp.g_varchar2_table(130) := '985BFCC3B275436137FC25261272E8F45E194D3CC8EB5F5D592D5BD66D97507928AF11E54D80359CBC09B0C68D56DE278000F07E0CB5F6C0FCE25FD8A37E23E3C372F0C41E194F4E3C16A78A6885ECD8B44B02BEF2BCC7EFD88543D2D9DD69A85F36063E';
wwv_flow_imp.g_varchar2_table(131) := 'C0840830345DA854620410002516509DDC31B7F817FEB5FFC8F8881C3CB1FB338BFFC318CD9FBB40D62CDAE048C81001E6B12202CC33A385B7092000BC1D3F6DAD37B7F817FEB5FF83C55F3DF9674EDBEB139FBCBAFD0B52EECFFF5B00F539E0E8B943D2';
wwv_flow_imp.g_varchar2_table(132) := 'D56BEC2641DE04F02640DB5F261A3B8E00D038F85E75BD1416FF87EC5FDBF186239F0154FFA999941C3FFF3122C0E444E74D80496054F72C0104806743A7A7E1E617FF627CF3DF6BE8C29E86BA46D9BA6687A3815469838F9D3F24F77AD81360063422C0';
wwv_flow_imp.g_varchar2_table(133) := '0C2DEA7A950002C0AB91D3D0EEC9644A7A6F0DC9F4F4744EEFC341F5DABFD08B7FF66FFE8F1A1D0E8664C753BB245C1ECEE98BDD0A691170EEA0DC33F83960FDD2A7E5E915CFD91DD6F3ED11019E0F210EE4208000608A7882805AFCFB6E0F492A6570F1';
wwv_flow_imp.g_varchar2_table(134) := 'DFF89C54860A77CE3FD36EFFD9E016439CF40C75CBA193FB0CC77AD5C2F5F2EC9A970CD72FD58AFB4EBF2BE7AF9F32E45E4575586A9A0A37E70C1945250864218000607AB89E80E9C5BFC0E7FC8D6CF87B08F9C1E25FD83C047DF15E397C6ABFA4A653A6';
wwv_flow_imp.g_varchar2_table(135) := '62BD6AC13A7976EDCBA6DA946265DE04946254F149114000300F5C4D80C5DF5E78AC2EFE0F4745043C208108B0370F69ED4E02080077C605AB4484C5DFDE341818E9978327F69A7EF27F7254440022C0DE4CA4B55B092000DC1A19CDED62F1B73701D4E2';
wwv_flow_imp.g_varchar2_table(136) := 'AFBEF94FA5A6EC75F487D6880044405E26129DB88A0002C055E1C0184580C5DFDE3CC8F7E2CFE780C7E3C1E7007BF393D6EE218000704F2CB084C5DFF61C30B3F8FB7C6552D71A93786F4292E39386C6E64D006F020C4D142A79820002C01361D2C3489E';
wwv_flow_imp.g_varchar2_table(137) := 'FCEDC5D9ECE25F3FB75A82E172999E9E91BE3B71448049FCBC0930098CEAAE238000705D48F43488C5DF5EDCAD2EFE0F47450458E38F08B0C68D56EE20800070471CB4B682C5DF5EF8ED2EFE88007BFCCD88808A9AB0D4CC2159903DE2B4CE17010440BE';
wwv_flow_imp.g_varchar2_table(138) := '48D28F25022CFE96B07DDA285F8B3F22C05E1C1001F6F8D1BA38041000C5E1CEA86CF8B33D07F2BDF82302EC850411608F1FAD0B4F00015078E68CC8E26F7B0E38B5F82302EC8566F7C9DFCAA59BE70C75C2E7004398A8E4200104808370E97A7602BCF6';
wwv_flow_imp.g_varchar2_table(139) := 'B737339C5EFC1101F6E28308B0C78FD685238000281C6B46E2C9DFF61C28D4E28F08B0172A44803D7EB42E0C0104406138330A8BBFED3950E8C51F11602F6488007BFC68ED3C010480F38C1981C5DFF61C181C19908327F71ACAEDAF32FC3D4CF2637BE0';
wwv_flow_imp.g_varchar2_table(140) := '3F74409E006B241101D6B8D1AA3004100085E1ACF5287CF3B7177EB5F81F3AB55726A7725FECE3C4E2CF9B007BF14304D8E3476BE70820009C634BCF3CF9DB9E036E59FC1101F6428908B0C78FD6CE10400038C3955E59FC6DCF01B72DFE88007B214504';
wwv_flow_imp.g_varchar2_table(141) := 'D8E347EBFC134000E49F293DB2F8DB9E036E5DFC1101F6428B08B0C78FD6F9258000C82F4F7A63F1B73D07DCBEF82302EC851811608F1FADF3470001903F96F4C4E26F7B0E7865F14704D80B3522C01E3F5AE7870002203F1CE985C5DFF61CF0DAE28F08';
wwv_flow_imp.g_varchar2_table(142) := 'B0177244803D7EB4B64F0001609F213D88C8543225BDB78724959ACEC9231C0CCBD60DCF4965B870D7A28E8C8FC8C1137B643C39EE4AFBBCBAF82302724EA7AC151001F6F8D1DA1E0104803D7EB466F1B73D07BCBEF82302EC4D0144803D7EB4B64E0001';
wwv_flow_imp.g_varchar2_table(143) := '609D1D2D59FC6DCF815259FC1101F6A60222C01E3F5A5B238000B0C68D562CFEB6E780E9C5BF2D26C148C0F6B84E77603A6DF0C2F5F2EC9A979C36CBF5FD9B1101557511893554B8DE270C7437010480BBE3E35AEBF8E66F2F34A617FFB9D5120C97DB1B';
wwv_flow_imp.g_varchar2_table(144) := 'B480ADCD8A80E5F3D6C873EB5F2DA085EE1CCA8C08A8995329153561773A82559E208000F04498DC65248BBFBD78985DFC1BDAAB2510F2CEE26FF5730022E00139A322A04CCAA4B6A5522255217B1392D6DA124000681B7A6B8EB3F85BE3F6B0D5506248';
wwv_flow_imp.g_varchar2_table(145) := '0E9ED86DF8621FAF2EFE88007BF3C48C08A89F1B9350D4FD9F86EC11A1B5130410004E502DD13ECD2CFEC140489EDDF83C47FD1E990B0F167F75AB5F32E70C51B7FA797DF14704E40C73D60A464580CFE793A60535E2F3FBEC0D486BED082000B40BB935';
wwv_flow_imp.g_varchar2_table(146) := '87CD2EFEDB36EC90AA48CCDA60165AB9FD9CBFB9C5DF27EAA9CE4BDFFC7385CCEC9E80550BD7C9B36B5ECED56DC9FFFBEE93BF934B37CFE6F4537D06A86BA9CA598F0A107894000280F99093008B7F4E44592B985BFC4BE7C9FF49286645007B02446466';
wwv_flow_imp.g_varchar2_table(147) := '467E7FE4E772F3DED59C93B0BE2D26E18A60CE7A5480C043020800E6425602D3A969E9BE3928A9A9DC19FED46B7F9EFC1FC7C9E2FF380F4480F95F383333D3F2AB7D3F91AEFEBB591BFBFD3E99B3A056D4E7230A048C10400018A1A4699D999919E9BB13';
wwv_flow_imp.g_varchar2_table(148) := '9789B1C99C0458FC3F8B88C57FF6698308C8F9E3F4990AC9C971F9C97BFF2063C9B1AC8D63F551A9AA8F9A1F80165A124000681976634E0FDC1B96C4F044CECA2CFE2CFE3927C913151001668989DCE8BA2CEF1CFE45CEB700CD8BEACC774E0B2D092000';
wwv_flow_imp.g_varchar2_table(149) := 'B40C7B6EA74706C664A867346745167F16FF9C93244305448079721F1E7F5B2EDFBE90B5616D73954463E406304F57BF160800FD629ED3E389C464FAD5FF8CCC64ADCBE2CFE29F7332E5A880083047703C99901FFEFEEF24359DCAD850258D9A33AFC65C';
wwv_flow_imp.g_varchar2_table(150) := 'C7D4D692000240CBB067765AFD42EEBE3E90F35ADF4079207DCEBFB047FD86D3E7E88D5FE9BB432AC3853B1AA5BEF91F3AB1479253B9F74CA88D5AF51E4BEFEBD48F8A5911B062FE5AD9B1EE15A7CC717DBFFB4FBF2BE7AE9FCA6A67D3FC5A290FFA5DEF';
wwv_flow_imp.g_varchar2_table(151) := '0B0616970002A0B8FC5D377ABC2F21C37D89AC76A914A45B37EC90FA5843C1EC2FAD73FEA57BD4CFEA84302B02743E22389288CB4FDEFF87AC6F01AA1B2BA4B23662351CB4D38400024093401B7133A58EFC5D1F10F5CB385B59B76CA37434CF37D2655E';
wwv_flow_imp.g_varchar2_table(152) := 'EAB0F8E705A3EB3B312B0256CE5F27DBD7B92B595067EF2DF9E4F659191C1E90C1917EF195F9A4BAA2466A62F5B2BC638D34D5B5E5250EB9F60284A3C17432290A04B2114000303F3E2530787F444687C6B31259D0B248562F5D57306A2CFE0543ED8A81';
wwv_flow_imp.g_varchar2_table(153) := 'CC8A00B7BC0948A5A6E4D0858FE4FCD55319F7CEF8CACA64F5A24DF2F48A1DE2F3D97B3D7FB7FB86BC7DF0AD8C312B2B2B9396C575A2FE4B814026020800E6469A80CAF6D77D6330EBC6BF68B042766E7959FCBEC2E41C77FBE23F3C1697FDC7F76897DB';
wwv_flow_imp.g_varchar2_table(154) := 'DFE91F19B322A0D87B02C61263F2AB833F4E3FF11B290DB139F2FA337F2AE188BD9DFA7FFF8BFF98F5E7B5616E359704190988C67510001A07FF51D707BA462411CFFEF4BF71F9D3D2D634B720C4BCB0F81F38B1579293B9F32494D2C53E0509BE48FA33';
wwv_flow_imp.g_varchar2_table(155) := '943A89921CCFBDA152D954CC3701FBCFBC2FE7AE9D308566E3B22DB279F90E536D9EACFCF33D3F94EE817B19FB88355448551DFB006C412EF1C60880120FB051F7BAAEF667DDF91F8BD4C8F6CD3B0BF2F4CFE26F346AA55DCFAC0828C69B80CEBE5BF2F6';
wwv_flow_imp.g_varchar2_table(156) := 'BE9FE53C32FB64A4D4ABF9AF3CFF2D69A86EB61CC403673F90B3578F676C1F8D85A5B6B9D272FF342C7D020880D28F714E0F936393D2737B286BBD67563D278D0DCEEFFA67F1CF192EAD2A981501857E13F0EE915FC8F5CECB9662B27CDE6A796EFD6B96';
wwv_flow_imp.g_varchar2_table(157) := 'DAAA4667AF1F9503A73FCAD83E1409A4AF94A64020130104007343E2BDA332DC9F39C7785D55A36C5DBFDDF14B4646C6DD7DCE7F786C480E9CD867F8B53FE7FCF3F3C3E56611F0D647DF97FEA15E4B8EB634B4C9179F7DD3525BD5E876F715F9EDC19F67';
wwv_flow_imp.g_varchar2_table(158) := '6C5F1EF04BD3825ACBFDD3B0F40920004A3FC6393D549BFF26935319EBAD9CBF5E16CD5B98B31F3B1578F2B743AFF4DBBA5504FCC3AFFF0F512700AC9468B842BEFDEADF58699A6ED31FEF96B73EFCAF19DBABDB01B917C0325E2D1A2200B408736627D5';
wwv_flow_imp.g_varchar2_table(159) := 'EEFFFB3706325650497F766E7C552AAB9CBB61ACB4167F9F34B4C744A563A5E49780591150883D013FF8CDFF2513063682CE46A2225229DF7AE5BFB70C693831283F7EF7BF646CAF369FB62CAEB7DC3F0D4B9F0002A0F4639CD5C3447C4206BA8633D6A9';
wwv_flow_imp.g_varchar2_table(160) := '89D6C9B60DCF89BFDC99A37FC9A9A4EC3EFA9E8C4F643F81A00C0C07C3E90C84854CEF3B3C1E9703C7D9EDEF961F13B322C0E93D01BFDCF723E9EAEBB484A7A37981BCB6E5AB96DAAA467D435DF2FF7EF42F99DF0094FBA4792137035A06AC4143048006';
wwv_flow_imp.g_varchar2_table(161) := '41CEE662AE5BFF96B4AC94E54B973B46E9C4C58FE5CEFD3B39FB0F0743B275C3F352192EDCAE6675CE9FA37E394353F00A6E1201FBCEBC2BE7AF65CFCB9F09D086655BE4291B47013B7B6EC9AF0FFC3423FF6038208D1D6C022CF804F5D08008000F05CB';
wwv_flow_imp.g_varchar2_table(162) := '095387BA47656430F306C0A7966D97E6E6394E0C2DA99994FC76EF2F6566267BEAE1074FFECFB1F83B12056F76EA16113034D22F6F7DF45F4DEF035037697EFDC5BF900A1B82F6935BE7E4A313BFCD18C0485548EA5A0A771996376792DE562300F48EBF';
wwv_flow_imp.g_varchar2_table(163) := 'F4DF1B96B1E1CCC96C76AC7D596A6A9DF92532353325BFDFF7ABAC770FB0F86B3E41B3B8EF161170E6EA51397836F371BCD95CD8B5F98BB2A86D99ADE07E7C6EB79CBC7224631FEA3220752910050299082000349F1B3DB78632665B531799BCB8F17589';
wwv_flow_imp.g_varchar2_table(164) := '54061DA374F8DC7EE9EEBD3F6BFF45F9E6CF6B7FC762ED44C7664580531B033F38FA1BB972F7BC211757CE5B27DBD7DBBFC4E8DD23FF26D73BAF661C931B010D8543EB4A0800ADC32F72FFFA804C4DA6665F800351D9B17E9784A301C728A91DD4FB8E7E';
wwv_flow_imp.g_varchar2_table(165) := '2889E4E357104742117966BDDAF0C7377FC7E09748C7664580531B036F745D963D27DE91F1E4EC9FD4A2A10A797EC36BD2DE29D9DED70000107349444154B4202FE47FFCEEFF23C38978C6BED4EB7FF519800201DE003007662570F793CC494C6AA2B5B2';
wwv_flow_imp.g_varchar2_table(166) := '65CD76519B899C2CEA24C0B92BA7A5B3E78EA8CBCB5A1ADB64D5A275122C77EECDC393FE98DBF0C7513F27E78395BE4D8B80F96BE4B975AF5A192A6B9BB189845CBD7B41EEF5DD96FB7DF7C4EF2F97A6BA6669AE6F9345AD2B2414CC4F6EFE8178AFFCEC';
wwv_flow_imp.g_varchar2_table(167) := 'C3EF67B5459D0070EAF44EDEC1D1615108F006A028D8DD33E8BD2BFD323D3D3DAB4155916A7966D50E0957146621567B026666A625E02BCC780F9D1E99189103C7F6C8C464EEA3883E1F8BBF7B66EFE3969815014BDA57C80B1B3FEF5677B2DA75F8FC6E';
wwv_flow_imp.g_varchar2_table(168) := '397539F3F77F4E007832AC05371A015070E4EE1A305B16C0507958B6AFDD25D1127E8D682609517AF1EFA89640D0DE5DEEEE9A01A5658D2E22E047BFFFCFA2E66EA6C2F7FFD29AD74E798300708AAC47FA5557AE8E2792B35A5B56E6939D6B5F95CA9AFC';
wwv_flow_imp.g_varchar2_table(169) := 'BCB6741B12D38B3F19FEDC16C259ED312B0296CD5B2DCFDBB894A7D050AEDFBB24EF7EFC2B5EFF171A7C098E870028C1A09A7169E0DEB024B21D035CF5B2D43438730CD08C9DF9AE6B7AF1E7C93FDF2170B43FB322C02B9F03D4BD033F7EF7EF2531319A';
wwv_flow_imp.g_varchar2_table(170) := '911FAFFF1D9D5A25D53902A0A4C269DE99A19E5151D9003395CD8BB64BF3DC395266BE6BD7B660F1776D68F26A58298A8083673F9433578F65E5C4EBFFBC4EA392EE0C0150D2E1CDED5CAE54C0CBDAD6CA828E0525F3DDDBF4E2CF6BFFDC93C8C535CC8A';
wwv_flow_imp.g_varchar2_table(171) := '80A5F356CACEF5AFBBD2239575F0A7EFFF93CC48F6CC99ECFE7765F85C691402C09561299C51136393D27B7B28E3808D554DB276C9E692D808687AF1E7B57FE126A283239915016EFD1CF0F33D3F94EE817B5949456361A96D2E5CEE0C07C346D7052080';
wwv_flow_imp.g_varchar2_table(172) := '00280064B70FD175B55F52A9D98F02AA6C80DB96EF92DA39DEDE07C0E2EFF659E8AC7D5E17017B4FBD23176E9CCE0AA9ACAC4C9A16D472F6DFD9A95452BD23004A2A9CD69C19E81A91443CF319F855ED1BA4A3639E943B7425B035AB8DB732BDF8F3DADF';
wwv_flow_imp.g_varchar2_table(173) := '385C0FD5342B02DCF239E0E0D90FE4CCD5E3394957D54524D640EEFF9CA0A8F0290104009341C64692D2DF9939A56843D51C59BB68B35454873D476B647C580E9ED823E3C9CC171E3D748A73FE9E0BAF6983CD8A80792D8BE4A54D5F4C67F42B46397CEE';
wwv_flow_imp.g_varchar2_table(174) := '233975E568CEA1CB037E699C57233E5F296DD7CDE936156C124000D804580ACDD52F45F51920DBB5BC1B166C95E6D6264FBD0530FDE4CF37FF5298CE397D302B02EA638DF2F96D5F9370A8B04FD7C72F1D94A317F7E7F44755686CAF9660C4D994DD860C';
wwv_flow_imp.g_varchar2_table(175) := 'A192A70820003C152EE78CEDBB1B97F1D1D91302A9516B2BEA65FDA2A7455D31EA85C2E2EF852815CF46B322405DE4F3FAB6AF495DACD171A3D56EFF03673E90DBDD370C8DA5127555CF29AC38316418955C4F0001E0FA1015C640B5F82B1190ADACE978';
wwv_flow_imp.g_varchar2_table(176) := '4ADADA5A5D7F2490C5BF3073C6EBA39815017E9F5F562E58279B966D936020FF9FC3A65293E927FE73D74E486A7AF61B3A9F64AE92FE34B4C7446D00A440C02C0104805962255C5F1D0754C7023395CA70B56C5CF48C54D547C5E7D25F38A3E3A372E0C4';
wwv_flow_imp.g_varchar2_table(177) := '6E194F1ABCD887D7FE253CA373BB665604A81E43C1B06C5CFA8CAC5EB8296F0BEFE5DBE7E4F0F93D9218CF9CE1EF496FD2DFFD3BAAC5E7F7E576941A10988500028069F12981E4F894F4DC1ACC4A647EE31299DFBC582AEB22AECB0E687AF167B73FB35F';
wwv_flow_imp.g_varchar2_table(178) := '44AC8800052E1C8AC8FC96C5B2B86D85B4D6B74BFA2E6B83656C6254EE745F4FBFE6EFECBD6D6AE15743A80DAB6AF12FE7622A83C4A9361B010400F3E23102FD9DC33236927DC7FCCAB91BA4B9A1C555A70258FC99C87609F4DF1B96B12CF76264EB5FED';
wwv_flow_imp.g_varchar2_table(179) := '115027066AABEAA5325A2D55914AA98C548BBA506B646C48E289B88C24866468B45FEEF5DE95FE78AF6573FDE53EA96F8B4920549C9309960DA7A1EB0820005C1792E21A34954CC9FD1B03598D50C981D6CE7B4A1AEA1B2552192CAEC122C2E25FF41094';
wwv_flow_imp.g_varchar2_table(180) := '8C01C37D0989F7255CEB4F20582EF5736324FB716D84BC651802C05BF12A88B5B91203292302FEA0AC9CBB5EEA6B1B245A1D2EDAE78081D1013972EAA04C4CF2CDBF2093438341545E0C754B66B663B1C5C0108A04A4AE2DC659FF62C02FD1311100251A';
wwv_flow_imp.g_varchar2_table(181) := '583B6E4DA7A6A5E7D6904C4D66DF89AC5E6F2E6959252DF573A5B2265CF05F4C77BBEFC8C98BC7647A26F78E6992FCD89911FAB59D9C9892BE3BF18C29B20B494425F7A9AC8B8ACAF44781403E092000F249B384FA529F02D48640B5412A5769ADED9085';
wwv_flow_imp.g_varchar2_table(182) := 'CDCBD31706A9A714A78B32E9D2B5F372E5CE454343B1F81BC244A5270828213CDC3F26A383E3457B1B108A06A4B6B98A57FECC4E470820001CC15A1A9D4E2426D34F41B9AE1F55DEAA4D50F3E72C93C6EA2689C4821208F8F30E4149919EFEFB72E1DA39';
wwv_flow_imp.g_varchar2_table(183) := '898F663FADF0707016FFBC8741BB0E5353D312EF4DC8587CC2D0CF825D40655226E1CAA054D4860B22A8EDDA4B7BEF12400078377605B15C5D12A4F604182DB1488D2C6C5A267535F5E95F62FE3C9C51560B7FDF40AF5CBC76560646FA8D9A923E2AD5C0';
wwv_flow_imp.g_varchar2_table(184) := '397FC3BCA8989D80FA2C10EF49C8782273C64C3B0CD5B9FE482C24D15848D4DF2910709A0002C069C225D0BF959DD10D554D32A7BA259D3A35120D49205C6E4A0CA84F0F638931B9D7DF295DBD776560B8CF1449253CD46E698E4A99C246650304D4DE98';
wwv_flow_imp.g_varchar2_table(185) := 'F19164FA4FB6C45906BA1295C92F142D9770654882618EF51961469DFC114000E48F6549F794884FC840D7B0251FABA3755253592F75B17A8904A3120E86A5CC57F6208B9ACA9D3223E96FAC135349999848487C7448EE0F74CAE0A8F1A7FD470D53BF48';
wwv_flow_imp.g_varchar2_table(186) := 'EB5A392A65295834324540ED13181F9D14F576607A6A5AA65333323D3D2DEAB381FAA336F0A94C7DEAECBEFAAFCF5F26BE725F7AB15797F7707B9F29DC54CE330104409E819672772A5360FFDDFCEC8C0E940725541E4E274A494E8D1B3AC667846DA42A';
wwv_flow_imp.g_varchar2_table(187) := '24B5CD95794BD16A644CEA40000210F02201048017A356449BD5538DBA34483DF1B8A9A88D53550D1C9572534CB00502107037010480BBE3E34AEBD4EB7AB531D06ADAD47C3BA55EA3D6B65449B8A2F85909F3ED1BFD41000210708A0002C029B21AF4AB';
wwv_flow_imp.g_varchar2_table(188) := 'AE101EEE1B93E478E61B049DC4A0F610545487D31713A96FAC140840000210304E0001609C1535331028B41060E1672A42000210B04F0001609F213DFC81801202EAB4C0C468D2500641B3E0D44528E1CA8054D4F0C46F961DF5210001083C490001C09C';
wwv_flow_imp.g_varchar2_table(189) := '7084803A1FAD84C0C32352560651DFF6D55129F56D3F9D5488D7FC5630D206021080C0AC0410004C0CC709A89303EA08616A3225EADCF454F20FE7A42753E9CB5654D6337F409D95F64BB9FA6FFA8F9F34A88E4786012000019D092000748E3EBE430002';
wwv_flow_imp.g_varchar2_table(190) := '108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C870004200001';
wwv_flow_imp.g_varchar2_table(191) := '9D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA1240';
wwv_flow_imp.g_varchar2_table(192) := '00681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039';
wwv_flow_imp.g_varchar2_table(193) := 'FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C';
wwv_flow_imp.g_varchar2_table(194) := '021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B042000';
wwv_flow_imp.g_varchar2_table(195) := '0108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D0';
wwv_flow_imp.g_varchar2_table(196) := '99000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D0104';
wwv_flow_imp.g_varchar2_table(197) := '80B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA3';
wwv_flow_imp.g_varchar2_table(198) := '8FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC721';
wwv_flow_imp.g_varchar2_table(199) := '0001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE43000210';
wwv_flow_imp.g_varchar2_table(200) := '8080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D';
wwv_flow_imp.g_varchar2_table(201) := '092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000';
wwv_flow_imp.g_varchar2_table(202) := '681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FA';
wwv_flow_imp.g_varchar2_table(203) := 'F80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C02';
wwv_flow_imp.g_varchar2_table(204) := '1080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099000240E7E8E33B04200001';
wwv_flow_imp.g_varchar2_table(205) := '08684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480B6A1C7710840000210D099';
wwv_flow_imp.g_varchar2_table(206) := '000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D092000748E3EBE430002108080B6041000DA861EC7210001084040670208009DA38FEF1080000420A02D010480';
wwv_flow_imp.g_varchar2_table(207) := 'B6A1C7710840000210D099000240E7E8E33B0420000108684B0001A06DE8711C021080000474268000D039FAF80E0108400002DA124000681B7A1C8700042000019D09FCFFA2CC500EBBD07CD40000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(5146643895553986)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(5150183230554007)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:3yhrn6vMomFS9lJSiUELavVJBvfPg1Nm_2g2zEGMqLs'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
end;
/
prompt --application/shared_components/security/authorizations/contribution_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(5150337084554007)
,p_name=>'Contribution Rights'
,p_static_id=>'contribution-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator,Contributor',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not a Contributor'
,p_version_scn=>'SH256:ciFz4rcxddalYIUr3Jinzh7tWbPXCTrEEDvj0GvJb6Y'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
end;
/
prompt --application/shared_components/security/authorizations/reader_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(5150221195554007)
,p_name=>'Reader Rights'
,p_static_id=>'reader-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if nvl(apex_app_setting.get_value(',
    '    p_name => ''ACCESS_CONTROL_SCOPE''),''x'') = ''ALL_USERS'' then',
    '    -- allow user not in the ACL to access the application',
    '    return true;',
    'else',
    '    -- require user to have at least one role',
    '    return apex_acl.has_user_any_roles (',
    '        p_application_id => :APP_ID, ',
    '        p_user_name      => :APP_USER);',
    'end if;')))).to_clob
,p_error_message=>'You are not authorized to view this application, either because you have not been granted access, or your account has been locked. Please contact the application administrator.'
,p_version_scn=>'SH256:rraFlo6EMInHtSUuxfoZXPob0ulO3Y_yKNkQ5x_t8NI'
,p_caching=>'BY_USER_BY_SESSION'
);
end;
/
prompt --application/shared_components/security/app_access_control/administrator
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(5149759292554001)
,p_static_id=>'ADMINISTRATOR'
,p_name=>'Administrator'
,p_description=>'Role assigned to application administrators.'
,p_version_scn=>'SH256:dheqzA6FvJpxO1XvRjEkdmp8Sopp4a5_9FwX9SJ6d2A'
);
end;
/
prompt --application/shared_components/security/app_access_control/contributor
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(5149938909554007)
,p_static_id=>'CONTRIBUTOR'
,p_name=>'Contributor'
,p_description=>'Role assigned to application contributors.'
,p_version_scn=>'SH256:E1I9yvnWl7TTVCZZdLycGZM5J4upKtPrWG-og_uLylc'
);
end;
/
prompt --application/shared_components/security/app_access_control/reader
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(5150003710554007)
,p_static_id=>'READER'
,p_name=>'Reader'
,p_description=>'Role assigned to application readers.'
,p_version_scn=>'SH256:vmP-ozbK0YK2PWJBw-FIve6SxhPxsqFi7yI6JPE-efc'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(5151110047554013)
,p_name=>'ACCESS_CONTROL_SCOPE'
,p_value=>'ACL_ONLY'
,p_is_required=>'N'
,p_valid_values=>'ACL_ONLY, ALL_USERS'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_comments=>'The default access level given to authenticated users who are not in the access control list'
,p_version_scn=>'SH256:wtFSXAJO6ZfBIDZaLT-NWeHYfr8jXR6d7K_DuhjTxbQ'
);
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/access_roles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5464823308554707)
,p_lov_name=>'ACCESS_ROLES'
,p_static_id=>'access-roles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select role_name d, role_id r',
'from APEX_APPL_ACL_ROLES where application_id = :APP_ID ',
'order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:hw1yHwou0QVtzlsCnrLSXndSn95AkdZHJv9ZCO7rHeg'
);
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5367540198554494)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(5367540198554494)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5368279668554496)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5367869614554495)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/email_username_format
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5472025016554715)
,p_lov_name=>'EMAIL_USERNAME_FORMAT'
,p_static_id=>'email-username-format'
,p_lov_query=>'.'||wwv_flow_imp.id(5472025016554715)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:og77UyB456nZ1KlCr4DAkFaNaKZm9jBHGC16mBmSJsk'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5472357193554716)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Email Addresses'
,p_lov_return_value=>'EMAIL'
,p_static_id=>'email'
);
end;
/
prompt --application/shared_components/user_interface/lovs/nguoi_dung_ten_dang_nhap
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5254745120554382)
,p_lov_name=>'NGUOI_DUNG.TEN_DANG_NHAP'
,p_static_id=>'nguoi-dung-ten-dang-nhap'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'NGUOI_DUNG'
,p_return_column_name=>'MA_ND'
,p_display_column_name=>'TEN_DANG_NHAP'
,p_default_sort_column_name=>'TEN_DANG_NHAP'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:EnjpCsKq4WBmu1WOvcBEvGELouPA7GCNP7aKHsbKvs8'
);
end;
/
prompt --application/shared_components/user_interface/lovs/nha_xuat_ban_ten_nxb
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5168556648554114)
,p_lov_name=>'NHA_XUAT_BAN.TEN_NXB'
,p_static_id=>'nha-xuat-ban-ten-nxb'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'NHA_XUAT_BAN'
,p_return_column_name=>'MA_NXB'
,p_display_column_name=>'TEN_NXB'
,p_default_sort_column_name=>'TEN_NXB'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:9qXPb_SOIHSnUFHtLoP0cwy8PurNU5XkF_CrGoQV5Bs'
);
end;
/
prompt --application/shared_components/user_interface/lovs/tac_gia_ten_tac_gia
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5167831527554113)
,p_lov_name=>'TAC_GIA.TEN_TAC_GIA'
,p_static_id=>'tac-gia-ten-tac-gia'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'TAC_GIA'
,p_return_column_name=>'MA_TAC_GIA'
,p_display_column_name=>'TEN_TAC_GIA'
,p_default_sort_column_name=>'TEN_TAC_GIA'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:0eYhDo7OFKp1otU71naWeOLucZvJim_yK946nxfMxkQ'
);
end;
/
prompt --application/shared_components/user_interface/lovs/the_loai_ten_the_loai
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5167180579554108)
,p_lov_name=>'THE_LOAI.TEN_THE_LOAI'
,p_static_id=>'the-loai-ten-the-loai'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'THE_LOAI'
,p_return_column_name=>'MA_THE_LOAI'
,p_display_column_name=>'TEN_THE_LOAI'
,p_default_sort_column_name=>'TEN_THE_LOAI'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:nB9Yk8LnXTtUI7i3-yzCeCbpxnRHwJCWESlEa1jWyDA'
);
end;
/
prompt --application/shared_components/user_interface/lovs/timeframe_4_weeks
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5384014209554524)
,p_lov_name=>'TIMEFRAME (4 WEEKS)'
,p_static_id=>'timeframe-4-weeks'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select disp,',
'       val as seconds',
'  from table( apex_util.get_timeframe_lov_data )',
' order by insert_order'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'SECONDS'
,p_display_column_name=>'DISP'
,p_version_scn=>'SH256:MHjq8a1C6UKgUTdUiXoLyw_rytnwJPhwCeLln9D4WW8'
);
end;
/
prompt --application/shared_components/user_interface/lovs/view_as_report_chart
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(5432081056554640)
,p_lov_name=>'VIEW_AS_REPORT_CHART'
,p_static_id=>'view-as-report-chart'
,p_lov_query=>'.'||wwv_flow_imp.id(5432081056554640)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:-NiiYPWYjIc3Pc-aCWde6UlxvjCf8ukbfArqZU7onD4'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5432750665554641)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Add Chart Page'
,p_lov_return_value=>'CHART'
,p_static_id=>'chart'
,p_lov_template=>'<span class="fa fa-pie-chart" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(5432345970554641)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Add Report Page'
,p_lov_return_value=>'REPORT'
,p_static_id=>'report'
,p_lov_template=>'<span class="fa fa-table" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(5151437110554018)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(5144293347553904)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5488808705554746)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5286622296554433)
,p_short_name=>unistr('Chi ti\1EBFt phi\1EBFu m\01B0\1EE3n')
,p_static_id=>unistr('chi-ti\1EBFt-phi\1EBFu-m\01B0\1EE3n')
,p_link=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>14
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5144491925553906)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5251524299554374)
,p_short_name=>unistr('Ng\01B0\1EDDi d\00F9ng')
,p_static_id=>unistr('ng\01B0\1EDDi-d\00F9ng')
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5230991195554343)
,p_short_name=>unistr('Nh\00E0 xu\1EA5t b\1EA3n')
,p_static_id=>unistr('nh\00E0-xu\1EA5t-b\1EA3n')
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5273618868554410)
,p_short_name=>unistr('Phi\1EBFu m\01B0\1EE3n')
,p_static_id=>unistr('phi\1EBFu-m\01B0\1EE3n')
,p_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>12
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5187530349554268)
,p_short_name=>unistr('S\00E1ch')
,p_static_id=>unistr('s\00E1ch')
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5200561314554298)
,p_short_name=>unistr('Th\1EC3 lo\1EA1i')
,p_static_id=>unistr('th\1EC3-lo\1EA1i')
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(5215702879554320)
,p_short_name=>unistr('T\00E1c gi\1EA3')
,p_static_id=>unistr('t\00E1c-gi\1EA3')
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(5145125836553915)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5143517998553896)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5148734207553998)
,p_build_option_name=>'Feature: About Page'
,p_static_id=>'feature-about-page'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:XJT0LyDPwECBH8IlgFn2KNvjd0rsRDXoOWkE0Llo7dI'
,p_feature_identifier=>'APPLICATION_ABOUT_PAGE'
,p_build_option_comment=>'About this application page.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5148063877553998)
,p_build_option_name=>'Feature: Access Control'
,p_static_id=>'feature-access-control'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:oflPhSoxb6RLGIrI0NPG8HuaDVyLNnJobFXxm8ThcXA'
,p_feature_identifier=>'APPLICATION_ACCESS_CONTROL'
,p_build_option_comment=>'Incorporate role based user authentication within your application and manage username mappings to application roles.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(5148173399553998)
,p_build_option_name=>'Feature: Activity Reporting'
,p_static_id=>'feature-activity-reporting'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:lzgblhVTHdsLZ2SVZQtKCpccbHJ-NIdtYcemlW_ATts'
,p_feature_identifier=>'APPLICATION_ACTIVITY_REPORTING'
,p_build_option_comment=>'Include numerous reports and charts on end user activity.'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(5143831899553901)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5367188305554493)
,p_plug_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors:t-Cards--featured t-Cards--block force-fa-lg:t-Cards--displayIcons:t-Cards--4cols:t-Cards--hideBody:t-Cards--animColorFill'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(5363340016554489)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2890197131116233323
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5164573813554085)
,p_plug_name=>unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n')
,p_static_id=>unistr('qu\1EA3n-l\00FD-th\01B0-vi\1EC7n')
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(990000000000101)
,p_plug_name=>'Tổng quan thư viện'
,p_static_id=>'tong-quan'
,p_region_template_options=>'#DEFAULT#:t-Region--noUI:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_html clob;',
'  procedure o(p_nhan varchar2, p_so number, p_icon varchar2, p_mau varchar2) is',
'  begin',
'    l_html := l_html || ''<div class="tv-o" style="border-left:5px solid '' || p_mau || ''">''',
'      || ''<span class="fa '' || p_icon || ''" style="color:'' || p_mau || ''"></span>''',
'      || ''<div><div class="tv-so">'' || to_char(p_so, ''FM999G999'') || ''</div>''',
'      || ''<div class="tv-nhan">'' || apex_escape.html(p_nhan) || ''</div></div></div>'';',
'  end;',
'begin',
'  l_html := ''<style>.tv-wrap{display:flex;gap:16px;flex-wrap:wrap}.tv-o{flex:1;min-width:170px;background:#fff;border-radius:8px;''',
'         || ''box-shadow:0 1px 4px #0002;padding:14px 16px;display:flex;gap:14px;align-items:center}.tv-o .fa{font-size:30px}''',
'         || ''.tv-so{font-size:26px;font-weight:700}.tv-nhan{color:#666}</style><div class="tv-wrap">'';',
'  for r in (select (select count(*) from sach) dau_sach,',
'                   (select nvl(sum(so_luong), 0) from sach) tong_ban,',
'                   (select count(*) from nguoi_dung where vai_tro = ''DOCGIA'') doc_gia,',
'                   (select count(*) from phieu_muon where trang_thai = ''DANGMUON'') dang_muon,',
'                   (select count(*) from phieu_muon where trang_thai = ''DANGMUON'' and han_tra < trunc(sysdate)) qua_han',
'            from dual) loop',
'    o(''Đầu sách'', r.dau_sach, ''fa-book'', ''#1f77b4'');',
'    o(''Tổng số bản'', r.tong_ban, ''fa-books'', ''#2ca02c'');',
'    o(''Độc giả'', r.doc_gia, ''fa-users'', ''#9467bd'');',
'    o(''Phiếu đang mượn'', r.dang_muon, ''fa-exchange'', ''#ff7f0e'');',
'    o(''Phiếu quá hạn'', r.qua_han, ''fa-warning'', ''#d62728'');',
'  end loop;',
'  return l_html || ''</div>'';',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(990000000000201)
,p_plug_name=>'Số đầu sách theo thể loại'
,p_static_id=>'sach-theo-the-loai'
,p_region_template_options=>'#DEFAULT#:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40

,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(990000000000202)
,p_region_id=>wwv_flow_imp.id(990000000000201)
,p_chart_type=>'bar'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(990000000000203)
,p_chart_id=>wwv_flow_imp.id(990000000000202)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Số đầu sách theo thể loại'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select tl.ten_the_loai as nhan, count(s.ma_sach) as so_luong',
'from the_loai tl left join sach s on s.ma_the_loai = tl.ma_the_loai',
'group by tl.ten_the_loai',
'order by 2 desc'))
,p_series_type=>'bar'
,p_items_value_column_name=>'SO_LUONG'
,p_items_label_column_name=>'NHAN'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_items_label_position=>'auto'
,p_items_label_display_as=>'PERCENT'
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(990000000000204)
,p_chart_id=>wwv_flow_imp.id(990000000000202)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(990000000000205)
,p_chart_id=>wwv_flow_imp.id(990000000000202)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(990000000000301)
,p_plug_name=>'Phiếu mượn theo trạng thái'
,p_static_id=>'phieu-theo-trang-thai'
,p_region_template_options=>'#DEFAULT#:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(990000000000302)
,p_region_id=>wwv_flow_imp.id(990000000000301)
,p_chart_type=>'donut'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(990000000000303)
,p_chart_id=>wwv_flow_imp.id(990000000000302)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Phiếu mượn theo trạng thái'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select decode(trang_thai, ''CHODUYET'', ''Chờ duyệt'', ''DANGMUON'', ''Đang mượn'', ''DATRA'', ''Đã trả'',',
'                         ''TUCHOI'', ''Từ chối'', ''DAHUY'', ''Đã hủy'', trang_thai) as nhan,',
'       count(*) as so_luong',
'from phieu_muon',
'group by trang_thai'))
,p_series_type=>'donut'
,p_items_value_column_name=>'SO_LUONG'
,p_items_label_column_name=>'NHAN'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'PERCENT'
,p_threshold_display=>'onIndicator'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>unistr('S\00E1ch')
,p_alias=>'DS-SACH'
,p_step_title=>unistr('S\00E1ch')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5186935900554265)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5179624636554225)
,p_plug_name=>'Saches'
,p_static_id=>unistr('s\00E1ch')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SACH'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5179751899554225)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:RP:P3_MA_SACH:\#MA_SACH#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5179751899554225
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5183661006554253)
,p_db_column_name=>'GIA_BIA'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Giá bìa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5182427760554249)
,p_db_column_name=>'MA_NXB'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Nhà xuất bản'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5168556648554114)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5180989046554237)
,p_db_column_name=>'MA_SACH'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Mã sách'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5182001552554248)
,p_db_column_name=>'MA_TAC_GIA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Tác giả'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5167831527554113)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5181635742554247)
,p_db_column_name=>'MA_THE_LOAI'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Thể loại'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5167180579554108)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5185263076554258)
,p_db_column_name=>'MO_TA'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Mô tả'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5182805728554251)
,p_db_column_name=>'NAM_XUAT_BAN'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Năm xuất bản'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5184871802554257)
,p_db_column_name=>'NGAY_NHAP'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Ngày nhập'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5184082500554255)
,p_db_column_name=>'SO_LUONG'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Số lượng'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5184492424554256)
,p_db_column_name=>'SO_LUONG_CON'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Số lượng còn'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5183295876554252)
,p_db_column_name=>'SO_TRANG'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Số trang'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5181344333554245)
,p_db_column_name=>'TEN_SACH'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Tên sách'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5288157200554445)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'MA_SACH:TEN_SACH:MA_THE_LOAI:MA_TAC_GIA:MA_NXB:NAM_XUAT_BAN:SO_TRANG:GIA_BIA:SO_LUONG:SO_LUONG_CON:NGAY_NHAP:MO_TA:'
,p_sort_column_1=>'MA_SACH'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5185648115554260)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5179624636554225)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:3::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5186047568554260)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5179624636554225)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5186435767554261)
,p_event_id=>wwv_flow_imp.id(5186047568554260)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5179624636554225)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Sách'
,p_alias=>'SACH'
,p_page_mode=>'MODAL'
,p_step_title=>'Sách'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5175576915554119)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5165876813554102)
,p_plug_name=>'Sách'
,p_static_id=>'sach'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SACH'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5175961630554119)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5175576915554119)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5176446013554120)
,p_button_id=>wwv_flow_imp.id(5175961630554119)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5177746708554123)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5175576915554119)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_MA_SACH'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5176907906554123)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5175576915554119)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_MA_SACH'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5177354423554123)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5175576915554119)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_MA_SACH'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5169957568554115)
,p_name=>'P3_GIA_BIA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Giá bìa'
,p_source=>'GIA_BIA'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5168468711554114)
,p_name=>'P3_MA_NXB'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Nhà xuất bản'
,p_source=>'MA_NXB'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'NHA_XUAT_BAN.TEN_NXB'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5166226619554102)
,p_name=>'P3_MA_SACH'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Mã sách'
,p_source=>'MA_SACH'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5167794201554113)
,p_name=>'P3_MA_TAC_GIA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Tác giả'
,p_source=>'MA_TAC_GIA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TAC_GIA.TEN_TAC_GIA'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5167002900554107)
,p_name=>'P3_MA_THE_LOAI'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Thể loại'
,p_source=>'MA_THE_LOAI'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'THE_LOAI.TEN_THE_LOAI'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5171580536554116)
,p_name=>'P3_MO_TA'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Mô tả'
,p_source=>'MO_TA'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>1000
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5169169050554114)
,p_name=>'P3_NAM_XUAT_BAN'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Năm xuất bản'
,p_source=>'NAM_XUAT_BAN'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5171131968554116)
,p_name=>'P3_NGAY_NHAP'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Ngày nhập'
,p_source=>'NGAY_NHAP'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5170324687554115)
,p_name=>'P3_SO_LUONG'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Số lượng'
,p_source=>'SO_LUONG'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5170791126554116)
,p_name=>'P3_SO_LUONG_CON'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Số lượng còn'
,p_source=>'SO_LUONG_CON'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5169517266554115)
,p_name=>'P3_SO_TRANG'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Số trang'
,p_source=>'SO_TRANG'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5166646143554106)
,p_name=>'P3_TEN_SACH'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_item_source_plug_id=>wwv_flow_imp.id(5165876813554102)
,p_prompt=>'Tên sách'
,p_source=>'TEN_SACH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>200
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5178992651554124)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5178992651554124
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5178147072554123)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5165876813554102)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Sach'
,p_static_id=>'initialize-form-sach'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5178147072554123
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5178556467554123)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5165876813554102)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Sach'
,p_static_id=>'process-form-sach'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5178556467554123
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>unistr('Th\1EC3 lo\1EA1i')
,p_alias=>'DS-THE-LOAI'
,p_step_title=>unistr('Th\1EC3 lo\1EA1i')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5199969491554297)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5196073654554287)
,p_plug_name=>'Thể loại'
,p_static_id=>unistr('th\1EC3-lo\1EA1i')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'THE_LOAI'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5196155283554287)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:RP:P5_MA_THE_LOAI:\#MA_THE_LOAI#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5196155283554287
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5197470358554291)
,p_db_column_name=>'MA_THE_LOAI'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Thể loại'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5198280541554295)
,p_db_column_name=>'MO_TA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Mô tả'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5197894236554294)
,p_db_column_name=>'TEN_THE_LOAI'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Tên thể loại'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5305422311554462)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'TEN_THE_LOAI:MO_TA'
,p_sort_column_1=>'TEN_THE_LOAI'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5198695676554296)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5196073654554287)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:5::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5199098377554297)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5196073654554287)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5199403132554297)
,p_event_id=>wwv_flow_imp.id(5199098377554297)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5196073654554287)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Thể loại'
,p_alias=>'THE-LOAI'
,p_page_mode=>'MODAL'
,p_step_title=>'Thể loại'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5191960747554284)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5189489470554282)
,p_plug_name=>'Thể loại'
,p_static_id=>'the-loai'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'THE_LOAI'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5192307711554285)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5191960747554284)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5192826124554285)
,p_button_id=>wwv_flow_imp.id(5192307711554285)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5194168502554286)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5191960747554284)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_MA_THE_LOAI'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5193378361554285)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5191960747554284)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_MA_THE_LOAI'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5193772614554286)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5191960747554284)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_MA_THE_LOAI'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5189833432554282)
,p_name=>'P5_MA_THE_LOAI'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5189489470554282)
,p_item_source_plug_id=>wwv_flow_imp.id(5189489470554282)
,p_prompt=>'Thể loại'
,p_source=>'MA_THE_LOAI'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5190601311554283)
,p_name=>'P5_MO_TA'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5189489470554282)
,p_item_source_plug_id=>wwv_flow_imp.id(5189489470554282)
,p_prompt=>'Mô tả'
,p_source=>'MO_TA'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>500
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5190260128554283)
,p_name=>'P5_TEN_THE_LOAI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5189489470554282)
,p_item_source_plug_id=>wwv_flow_imp.id(5189489470554282)
,p_prompt=>'Tên thể loại'
,p_source=>'TEN_THE_LOAI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5195346105554286)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5195346105554286
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5194596083554286)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5189489470554282)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form The Loai'
,p_static_id=>'initialize-form-the-loai'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5194596083554286
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5194931343554286)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5189489470554282)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form The Loai'
,p_static_id=>'process-form-the-loai'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5194931343554286
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>unistr('T\00E1c gi\1EA3')
,p_alias=>'DS-TAC-GIA'
,p_step_title=>unistr('T\00E1c gi\1EA3')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5215166757554320)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5210465906554308)
,p_plug_name=>'Tác giả'
,p_static_id=>unistr('t\00E1c-gi\1EA3')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'TAC_GIA'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5210573980554308)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:RP:P7_MA_TAC_GIA:\#MA_TAC_GIA#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5210573980554308
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5211880070554312)
,p_db_column_name=>'MA_TAC_GIA'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Tác giả'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5212619971554315)
,p_db_column_name=>'NAM_SINH'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Năm sinh'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5213064245554317)
,p_db_column_name=>'QUOC_TICH'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Quốc tịch'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5212241687554314)
,p_db_column_name=>'TEN_TAC_GIA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Tên tác giả'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5213410940554318)
,p_db_column_name=>'TIEU_SU'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Tiểu sử'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5311193528554466)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'TEN_TAC_GIA:NAM_SINH:QUOC_TICH:TIEU_SU'
,p_sort_column_1=>'TEN_TAC_GIA'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5213885392554319)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5210465906554308)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:7::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5214218036554320)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5210465906554308)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5214604757554320)
,p_event_id=>wwv_flow_imp.id(5214218036554320)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5210465906554308)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Tác giả'
,p_alias=>'TAC-GIA'
,p_page_mode=>'MODAL'
,p_step_title=>'Tác giả'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5206398325554306)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5202411632554304)
,p_plug_name=>'Tác giả'
,p_static_id=>'tac-gia'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'TAC_GIA'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5206778208554307)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5206398325554306)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5207279130554307)
,p_button_id=>wwv_flow_imp.id(5206778208554307)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5208551345554308)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5206398325554306)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_MA_TAC_GIA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5207744898554307)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5206398325554306)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P7_MA_TAC_GIA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5208169411554307)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5206398325554306)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_MA_TAC_GIA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5202857713554305)
,p_name=>'P7_MA_TAC_GIA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_item_source_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_prompt=>'Tác giả'
,p_source=>'MA_TAC_GIA'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5203653500554305)
,p_name=>'P7_NAM_SINH'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_item_source_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_prompt=>'Năm sinh'
,p_source=>'NAM_SINH'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5204049589554305)
,p_name=>'P7_QUOC_TICH'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_item_source_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_prompt=>'Quốc tịch'
,p_source=>'QUOC_TICH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5203276612554305)
,p_name=>'P7_TEN_TAC_GIA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_item_source_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_prompt=>'Tên tác giả'
,p_source=>'TEN_TAC_GIA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5204447094554306)
,p_name=>'P7_TIEU_SU'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_item_source_plug_id=>wwv_flow_imp.id(5202411632554304)
,p_prompt=>'Tiểu sử'
,p_source=>'TIEU_SU'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>1000
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5209749902554308)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5209749902554308
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5208915602554308)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5202411632554304)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Tac Gia'
,p_static_id=>'initialize-form-tac-gia'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5208915602554308
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5209315654554308)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5202411632554304)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Tac Gia'
,p_static_id=>'process-form-tac-gia'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5209315654554308
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>unistr('Nh\00E0 xu\1EA5t b\1EA3n')
,p_alias=>'DS-NHA-XUAT-BAN'
,p_step_title=>unistr('Nh\00E0 xu\1EA5t b\1EA3n')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5230322652554343)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5225638824554331)
,p_plug_name=>'Nhà xuất bản'
,p_static_id=>unistr('nh\00E0-xu\1EA5t-b\1EA3n')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'NHA_XUAT_BAN'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5225784175554331)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:RP:P9_MA_NXB:\#MA_NXB#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5225784175554331
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5227807443554338)
,p_db_column_name=>'DIA_CHI'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Địa chỉ'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5228291923554340)
,p_db_column_name=>'DIEN_THOAI'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Điện thoại'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5228685537554341)
,p_db_column_name=>'EMAIL'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Email'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5227055792554335)
,p_db_column_name=>'MA_NXB'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Nhà xuất bản'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5227446330554337)
,p_db_column_name=>'TEN_NXB'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Tên nhà xuất bản'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5319572867554470)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'TEN_NXB:DIA_CHI:DIEN_THOAI:EMAIL'
,p_sort_column_1=>'TEN_NXB'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5229055625554342)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5225638824554331)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:9::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5229476458554342)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5225638824554331)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5229892192554343)
,p_event_id=>wwv_flow_imp.id(5229476458554342)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5225638824554331)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Nhà xuất bản'
,p_alias=>'NHA-XUAT-BAN'
,p_page_mode=>'MODAL'
,p_step_title=>'Nhà xuất bản'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5221551542554329)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5217656702554327)
,p_plug_name=>'Nhà xuất bản'
,p_static_id=>'nha-xuat-ban'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'NHA_XUAT_BAN'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5221974843554329)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5221551542554329)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5222477780554329)
,p_button_id=>wwv_flow_imp.id(5221974843554329)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5223768973554330)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5221551542554329)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P9_MA_NXB'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5222993860554330)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5221551542554329)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P9_MA_NXB'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5223371809554330)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5221551542554329)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P9_MA_NXB'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5218848046554328)
,p_name=>'P9_DIA_CHI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_item_source_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_prompt=>'Địa chỉ'
,p_source=>'DIA_CHI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5219289570554328)
,p_name=>'P9_DIEN_THOAI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_item_source_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_prompt=>'Điện thoại'
,p_source=>'DIEN_THOAI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>15
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5219629126554328)
,p_name=>'P9_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_item_source_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5218034150554327)
,p_name=>'P9_MA_NXB'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_item_source_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_prompt=>'Nhà xuất bản'
,p_source=>'MA_NXB'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5218413863554328)
,p_name=>'P9_TEN_NXB'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_item_source_plug_id=>wwv_flow_imp.id(5217656702554327)
,p_prompt=>'Tên nhà xuất bản'
,p_source=>'TEN_NXB'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5224947668554331)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5224947668554331
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5224124270554330)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5217656702554327)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Nha Xuat Ban'
,p_static_id=>'initialize-form-nha-xuat-ban'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5224124270554330
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5224508934554330)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5217656702554327)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Nha Xuat Ban'
,p_static_id=>'process-form-nha-xuat-ban'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5224508934554330
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>unistr('Ng\01B0\1EDDi d\00F9ng')
,p_alias=>'DS-NGUOI-DUNG'
,p_step_title=>unistr('Ng\01B0\1EDDi d\00F9ng')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5250909097554374)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5244233789554356)
,p_plug_name=>'Người dùng'
,p_static_id=>unistr('ng\01B0\1EDDi-d\00F9ng')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'NGUOI_DUNG'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5244335207554356)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:RP:P11_MA_ND:\#MA_ND#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5244335207554356
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5248048989554368)
,p_db_column_name=>'DIA_CHI'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Địa chỉ'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5247641262554367)
,p_db_column_name=>'DIEN_THOAI'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Điện thoại'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5247220555554365)
,p_db_column_name=>'EMAIL'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Email'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5246800585554364)
,p_db_column_name=>'HO_TEN'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Họ tên'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5248877870554371)
,p_db_column_name=>'KICH_HOAT'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Kích hoạt'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D0'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5246462163554363)
,p_db_column_name=>'MAT_KHAU_HASH'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Mật khẩu (SHA-256)'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5245663842554359)
,p_db_column_name=>'MA_ND'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Mã ND'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5249207488554372)
,p_db_column_name=>'NGAY_TAO'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Ngày tạo'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5246012496554361)
,p_db_column_name=>'TEN_DANG_NHAP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Tên đăng nhập'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5248485573554369)
,p_db_column_name=>'VAI_TRO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Vai trò'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5327691589554473)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'TEN_DANG_NHAP:MAT_KHAU_HASH:HO_TEN:EMAIL:DIEN_THOAI:DIA_CHI:VAI_TRO:KICH_HOAT:NGAY_TAO'
,p_sort_column_1=>'TEN_DANG_NHAP'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5249649834554373)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5244233789554356)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:11::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5250029076554373)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5244233789554356)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5250420961554374)
,p_event_id=>wwv_flow_imp.id(5250029076554373)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5244233789554356)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Người dùng'
,p_alias=>'NGUOI-DUNG'
,p_page_mode=>'MODAL'
,p_step_title=>'Người dùng'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5240157477554353)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5232754694554350)
,p_plug_name=>'Người dùng'
,p_static_id=>'nguoi-dung'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'NGUOI_DUNG'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5240588480554354)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5240157477554353)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5241028885554354)
,p_button_id=>wwv_flow_imp.id(5240588480554354)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5242389039554355)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5240157477554353)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_MA_ND'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5241558574554354)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5240157477554353)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P11_MA_ND'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5241930617554354)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5240157477554353)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_MA_ND'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5235552301554351)
,p_name=>'P11_DIA_CHI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Địa chỉ'
,p_source=>'DIA_CHI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5235147842554351)
,p_name=>'P11_DIEN_THOAI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Điện thoại'
,p_source=>'DIEN_THOAI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>15
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5234743637554351)
,p_name=>'P11_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5234307714554351)
,p_name=>'P11_HO_TEN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Họ tên'
,p_source=>'HO_TEN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5236399190554352)
,p_name=>'P11_KICH_HOAT'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Kích hoạt'
,p_source=>'KICH_HOAT'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5233978482554351)
,p_name=>'P11_MAT_KHAU_HASH'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Mật khẩu (SHA-256)'
,p_source=>'MAT_KHAU_HASH'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>200
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5233149089554350)
,p_name=>'P11_MA_ND'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Mã ND'
,p_source=>'MA_ND'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5236769380554352)
,p_name=>'P11_NGAY_TAO'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Ngày tạo'
,p_source=>'NGAY_TAO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5233548767554350)
,p_name=>'P11_TEN_DANG_NHAP'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Tên đăng nhập'
,p_source=>'TEN_DANG_NHAP'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5235947506554352)
,p_name=>'P11_VAI_TRO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_item_source_plug_id=>wwv_flow_imp.id(5232754694554350)
,p_prompt=>'Vai trò'
,p_source=>'VAI_TRO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5243572348554355)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5243572348554355
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5242731662554355)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5232754694554350)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Nguoi Dung'
,p_static_id=>'initialize-form-nguoi-dung'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5242731662554355
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5243199128554355)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5232754694554350)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Nguoi Dung'
,p_static_id=>'process-form-nguoi-dung'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5243199128554355
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>unistr('Phi\1EBFu m\01B0\1EE3n')
,p_alias=>'DS-PHIEU-MUON'
,p_step_title=>unistr('Phi\1EBFu m\01B0\1EE3n')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5273013551554410)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5265960407554390)
,p_plug_name=>'Phiếu mượn'
,p_static_id=>unistr('phi\1EBFu-m\01B0\1EE3n')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PHIEU_MUON'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5266096656554390)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:RP:P13_MA_PHIEU:\#MA_PHIEU#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5266096656554390
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5271394949554408)
,p_db_column_name=>'GHI_CHU'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Ghi chú'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5269790097554403)
,p_db_column_name=>'HAN_TRA'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Hạn trả'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5268152827554397)
,p_db_column_name=>'MA_DOC_GIA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Độc giả'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5254745120554382)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5267301836554394)
,p_db_column_name=>'MA_PHIEU'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Mã phiếu'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5268580642554399)
,p_db_column_name=>'MA_THU_THU'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Thủ thư'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(5254745120554382)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5268913021554400)
,p_db_column_name=>'NGAY_DANG_KY'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Ngày đăng ký'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5269363311554401)
,p_db_column_name=>'NGAY_MUON'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Ngày mượn'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5270163375554404)
,p_db_column_name=>'NGAY_TRA'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Ngày trả'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5267758061554396)
,p_db_column_name=>'SO_PHIEU'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Số phiếu'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5270920697554406)
,p_db_column_name=>'TIEN_PHAT'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Tiền phạt'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5270566849554405)
,p_db_column_name=>'TRANG_THAI'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Trạng thái'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5342030909554479)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SO_PHIEU:MA_DOC_GIA:MA_THU_THU:NGAY_DANG_KY:NGAY_MUON:HAN_TRA:NGAY_TRA:TRANG_THAI:TIEN_PHAT:GHI_CHU'
,p_sort_column_1=>'SO_PHIEU'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5271760372554409)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5265960407554390)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:13::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5272183055554410)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5265960407554390)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5272566237554410)
,p_event_id=>wwv_flow_imp.id(5272183055554410)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5265960407554390)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Phiếu mượn'
,p_alias=>'PHIEU-MUON'
,p_page_mode=>'MODAL'
,p_step_title=>'Phiếu mượn'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5261892966554388)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5253434950554381)
,p_plug_name=>'Phiếu mượn'
,p_static_id=>'phieu-muon'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PHIEU_MUON'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5262274316554388)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5261892966554388)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5262706329554389)
,p_button_id=>wwv_flow_imp.id(5262274316554388)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5264028248554389)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5261892966554388)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P13_MA_PHIEU'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5263228234554389)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5261892966554388)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P13_MA_PHIEU'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5263601217554389)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5261892966554388)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P13_MA_PHIEU'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5258117279554387)
,p_name=>'P13_GHI_CHU'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Ghi chú'
,p_source=>'GHI_CHU'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>500
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5256512205554386)
,p_name=>'P13_HAN_TRA'
,p_source_data_type=>'DATE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Hạn trả'
,p_source=>'HAN_TRA'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5254645697554382)
,p_name=>'P13_MA_DOC_GIA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Độc giả'
,p_source=>'MA_DOC_GIA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'NGUOI_DUNG.TEN_DANG_NHAP'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5253871489554382)
,p_name=>'P13_MA_PHIEU'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Mã phiếu'
,p_source=>'MA_PHIEU'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5255318632554385)
,p_name=>'P13_MA_THU_THU'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Thủ thư'
,p_source=>'MA_THU_THU'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'NGUOI_DUNG.TEN_DANG_NHAP'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5255747030554385)
,p_name=>'P13_NGAY_DANG_KY'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Ngày đăng ký'
,p_source=>'NGAY_DANG_KY'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5256150802554386)
,p_name=>'P13_NGAY_MUON'
,p_source_data_type=>'DATE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Ngày mượn'
,p_source=>'NGAY_MUON'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5256902886554386)
,p_name=>'P13_NGAY_TRA'
,p_source_data_type=>'DATE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Ngày trả'
,p_source=>'NGAY_TRA'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5254251156554382)
,p_name=>'P13_SO_PHIEU'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Số phiếu'
,p_source=>'SO_PHIEU'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5257770576554387)
,p_name=>'P13_TIEN_PHAT'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Tiền phạt'
,p_source=>'TIEN_PHAT'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5257383864554387)
,p_name=>'P13_TRANG_THAI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_item_source_plug_id=>wwv_flow_imp.id(5253434950554381)
,p_prompt=>'Trạng thái'
,p_source=>'TRANG_THAI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5265282423554390)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5265282423554390
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5264439714554389)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5253434950554381)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Phieu Muon'
,p_static_id=>'initialize-form-phieu-muon'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5264439714554389
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5264889162554390)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5253434950554381)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Phieu Muon'
,p_static_id=>'process-form-phieu-muon'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5264889162554390
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>unistr('Chi ti\1EBFt phi\1EBFu m\01B0\1EE3n')
,p_alias=>'DS-CHI-TIET-PHIEU-MUON'
,p_step_title=>unistr('Chi ti\1EBFt phi\1EBFu m\01B0\1EE3n')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5286049373554433)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5282157234554423)
,p_plug_name=>'Chi tiết phiếu mượn'
,p_static_id=>unistr('chi-ti\1EBFt-phi\1EBFu-m\01B0\1EE3n')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'CHI_TIET_PHIEU_MUON'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5282206864554423)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:RP:P15_MA_PHIEU,P15_MA_SACH:\#MA_PHIEU#\,\#MA_SACH#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(5150337084554007)
,p_internal_uid=>5282206864554423
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5283504080554427)
,p_db_column_name=>'MA_PHIEU'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Mã phiếu'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5283922768554430)
,p_db_column_name=>'MA_SACH'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'B'
,p_column_label=>'Mã sách'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5284362908554431)
,p_db_column_name=>'SO_LUONG'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Số lượng'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D0'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5357655138554485)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'MA_SACH:SO_LUONG'
,p_sort_column_1=>'MA_SACH'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5284723254554433)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5282157234554423)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:15::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5285164444554433)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5282157234554423)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5285599242554433)
,p_event_id=>wwv_flow_imp.id(5285164444554433)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5282157234554423)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00015
begin
wwv_flow_imp_page.create_page(
 p_id=>15
,p_name=>'Chi tiết phiếu mượn'
,p_alias=>'CHI-TIET-PHIEU-MUON'
,p_page_mode=>'MODAL'
,p_step_title=>'Chi tiết phiếu mượn'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(5150337084554007)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5278057940554418)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5275519985554417)
,p_plug_name=>'Chi tiết phiếu mượn'
,p_static_id=>'chi-tiet-phieu-muon'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'CHI_TIET_PHIEU_MUON'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5278402442554419)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5278057940554418)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5278938519554419)
,p_button_id=>wwv_flow_imp.id(5278402442554419)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5280294275554420)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5278057940554418)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>':P15_MA_PHIEU is null or :P15_MA_SACH is null'
,p_button_condition2=>'SQL'
,p_button_condition_type=>'EXPRESSION'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5279447944554419)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5278057940554418)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>':P15_MA_PHIEU is not null and :P15_MA_SACH is not null'
,p_button_condition2=>'SQL'
,p_button_condition_type=>'EXPRESSION'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5279811211554420)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5278057940554418)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>':P15_MA_PHIEU is not null and :P15_MA_SACH is not null'
,p_button_condition2=>'SQL'
,p_button_condition_type=>'EXPRESSION'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5275969424554417)
,p_name=>'P15_MA_PHIEU'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5275519985554417)
,p_item_source_plug_id=>wwv_flow_imp.id(5275519985554417)
,p_prompt=>'Mã phiếu'
,p_source=>'MA_PHIEU'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5276330493554418)
,p_name=>'P15_MA_SACH'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5275519985554417)
,p_item_source_plug_id=>wwv_flow_imp.id(5275519985554417)
,p_prompt=>'Mã sách'
,p_source=>'MA_SACH'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5276702345554418)
,p_name=>'P15_SO_LUONG'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5275519985554417)
,p_item_source_plug_id=>wwv_flow_imp.id(5275519985554417)
,p_prompt=>'Số lượng'
,p_source=>'SO_LUONG'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5281400317554422)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>5281400317554422
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5280666915554421)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(5275519985554417)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Chi Tiet Phieu Muon'
,p_static_id=>'initialize-form-chi-tiet-phieu-muon'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>5280666915554421
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5281048865554422)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5275519985554417)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Chi Tiet Phieu Muon'
,p_static_id=>'process-form-chi-tiet-phieu-muon'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5281048865554422
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n - Log In')
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5157652242554035)
,p_plug_name=>unistr('Qu\1EA3n l\00FD Th\01B0 vi\1EC7n')
,p_static_id=>unistr('qu\1EA3n-l\00FD-th\01B0-vi\1EC7n')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5159174617554073)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5157652242554035)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5158419835554069)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5157652242554035)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5158806614554072)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5157652242554035)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5158043967554068)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5157652242554035)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5163296330554079)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5163296330554079
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5162813821554079)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>5162813821554079
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5159571727554074)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5159571727554074
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5160538337554078)
,p_page_process_id=>wwv_flow_imp.id(5159571727554074)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5161036559554078)
,p_page_process_id=>wwv_flow_imp.id(5159571727554074)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5160003712554077)
,p_page_process_id=>wwv_flow_imp.id(5159571727554074)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5161446356554078)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5161446356554078
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5162432655554078)
,p_page_process_id=>wwv_flow_imp.id(5161446356554078)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(5161941104554078)
,p_page_process_id=>wwv_flow_imp.id(5161446356554078)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5494891670554750)
,p_plug_name=>'Access Control'
,p_static_id=>'access-control'
,p_parent_plug_id=>wwv_flow_imp.id(5494433216554750)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5499198119554764)
,p_plug_name=>'Access Control Actions'
,p_static_id=>'access-control-actions'
,p_parent_plug_id=>wwv_flow_imp.id(5494891670554750)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(5492318637554748)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5495606142554751)
,p_plug_name=>'ACL Information'
,p_static_id=>'acl-information'
,p_parent_plug_id=>wwv_flow_imp.id(5494891670554750)
,p_region_css_classes=>'margin-sm'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--horizontal:t-Alert--noIcon:t-Alert--warning:t-Alert--accessibleHeading'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_acl_scope varchar2(45);',
'begin',
'    l_acl_scope := apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' );',
'',
'    if l_acl_scope = ''ALL_USERS'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ALL_USERS'');',
'    elsif l_acl_scope = ''ACL_ONLY'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_ONLY'');',
'    else',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_VALUE_INVALID'', l_acl_scope);',
'    end if;',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5494081831554750)
,p_plug_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_parent_plug_id=>wwv_flow_imp.id(5493650875554749)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(5489023522554746)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5488230048554745)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(5144293347553904)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5493650875554749)
,p_plug_name=>'Column 1'
,p_static_id=>'column-1'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5494433216554750)
,p_plug_name=>'Column 2'
,p_static_id=>'column-2'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5496008052554752)
,p_name=>'User Counts Report'
,p_static_id=>'user-counts-report'
,p_parent_plug_id=>wwv_flow_imp.id(5494891670554750)
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select r.role_name,',
'       (select count(*)',
'          from apex_appl_acl_user_roles ur',
'         where r.role_id = ur.role_id) user_count,',
'       r.role_id',
'  from apex_appl_acl_roles r',
' where r.application_id = :APP_ID',
' group by r.role_name, r.role_id',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2103942766914282568
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5497554440554761)
,p_query_column_id=>3
,p_column_alias=>'ROLE_ID'
,p_column_display_sequence=>3
,p_column_heading=>'Role Id'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5496712040554759)
,p_query_column_id=>1
,p_column_alias=>'ROLE_NAME'
,p_column_display_sequence=>1
,p_column_heading=>'Role Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5497138171554760)
,p_query_column_id=>2
,p_column_alias=>'USER_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'User Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5495286218554751)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5494891670554750)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Add User'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:RP,10022::'
,p_icon_css_classes=>'fa-user-plus'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5498284846554762)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(5495286218554751)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5498673671554764)
,p_event_id=>wwv_flow_imp.id(5498284846554762)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5496008052554752)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Activity Dashboard'
,p_alias=>'ACTIVITY-DASHBOARD'
,p_page_mode=>'MODAL'
,p_step_title=>'Activity Dashboard'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5369414038554497)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5368685348554497)
,p_plug_name=>'Hourly Page Events'
,p_static_id=>'hourly-page-events'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(5368765867554497)
,p_region_id=>wwv_flow_imp.id(5368685348554497)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_time_axis_type=>'enabled'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(5370773204554499)
,p_chart_id=>wwv_flow_imp.id(5368765867554497)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with nw as (',
'    -- APEX_ACTIVITY_LOG uses dates; convert system time to local time zone.',
'    select from_tz( cast( sysdate as timestamp ), to_char( systimestamp, ''TZR'' ) ) at local as tm from sys.dual',
'),',
'window as (',
'    select',
'         trunc(nw.tm - ((level-1)/24),''HH'') start_tm,',
'         trunc(nw.tm - ((level-2)/24),''HH'') end_tm,',
'         trunc(sysdate-((level-1)/24),''HH'') log_start_tm,',
'         trunc(sysdate-((level-2)/24),''HH'') log_end_tm',
'    from nw',
'    connect by level <= round( 24 * ( 1/24/60/60 * nvl(:P10010_TIMEFRAME,1) ) )',
')',
'select w.start_tm log_time,',
'       ( select count(*)',
'           from apex_activity_log l',
'          where l.flow_id = :app_id',
'            and l.time_stamp between w.log_start_tm and w.log_end_tm ) as value',
'from window w',
'order by 1'))
,p_max_row_count=>350
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LOG_TIME'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5371983051554501)
,p_chart_id=>wwv_flow_imp.id(5368765867554497)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_type=>'datetime-short'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'on'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5371358793554500)
,p_chart_id=>wwv_flow_imp.id(5368765867554497)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5369394437554497)
,p_name=>'Latest Activity'
,p_static_id=>'latest-activity'
,p_template=>4075786578761660127
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_new_grid_row=>false
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc       as username,',
'       max(time_stamp) as last_activity',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'   and userid_lc  is not null',
' group by userid_lc',
' order by 2 desc'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No activities found'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5380839226554521)
,p_query_column_id=>2
,p_column_alias=>'LAST_ACTIVITY'
,p_column_display_sequence=>2
,p_column_heading=>'Last Activity'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5380458460554520)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5368818312554497)
,p_plug_name=>'Most Active Pages'
,p_static_id=>'most-active-pages'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(5368908869554497)
,p_region_id=>wwv_flow_imp.id(5368818312554497)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(5375711001554503)
,p_chart_id=>wwv_flow_imp.id(5368908869554497)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select x.step_id||''. ''||(select page_name from apex_application_pages p where p.application_id = :app_id and page_id = x.step_id) label, ',
'        value',
'from ( select step_id,',
'              count(*) as value',
'         from apex_activity_log',
'        where flow_id = :app_id',
'          and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'          and step_id is not null',
'        group by step_id',
'        order by 2 desc',
'     ) x'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5376357186554503)
,p_chart_id=>wwv_flow_imp.id(5368908869554497)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5376988128554503)
,p_chart_id=>wwv_flow_imp.id(5368908869554497)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5369214635554497)
,p_name=>'Recent Errors'
,p_static_id=>'recent-errors'
,p_template=>4075786578761660127
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sqlerrm    label,',
'       time_stamp value',
'  from apex_activity_log',
' where flow_id    = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'   and sqlerrm    is not null',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5378191515554510)
,p_query_column_id=>1
,p_column_alias=>'LABEL'
,p_column_display_sequence=>1
,p_column_heading=>'Label'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5378558119554513)
,p_query_column_id=>2
,p_column_alias=>'VALUE'
,p_column_display_sequence=>2
,p_column_heading=>'Value'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5369098187554497)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(5369191875554497)
,p_region_id=>wwv_flow_imp.id(5369098187554497)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(5373231832554502)
,p_chart_id=>wwv_flow_imp.id(5369191875554497)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') ) as label,',
'       count(*) as value',
'from apex_activity_log',
'where flow_id = :app_id',
'and time_stamp >= sysdate - ( 1/24/60/60 * :P10010_TIMEFRAME )',
'group by nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') )',
'order by 2 desc'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10010_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5373868926554502)
,p_chart_id=>wwv_flow_imp.id(5369191875554497)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(5374478789554503)
,p_chart_id=>wwv_flow_imp.id(5369191875554497)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5382187222554523)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5368685348554497)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:RP,10011::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5382944300554523)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5369098187554497)
,p_button_name=>'VIEW_ACTIVITY_BY_USER2'
,p_static_id=>'view-activity-by-user2'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.:RP,10011::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5382578079554523)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5368818312554497)
,p_button_name=>'VIEW_ACTIVITY_DETAILS'
,p_static_id=>'view-activity-details'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10014:&APP_SESSION.::&DEBUG.:RP,10014::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5383336494554524)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5369214635554497)
,p_button_name=>'VIEW_RECENT_ERRORS'
,p_static_id=>'view-recent-errors'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10012:&APP_SESSION.::&DEBUG.:RP,10012::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5369540182554497)
,p_name=>'P10010_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5369414038554497)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5369618174554497)
,p_name=>'Change Filters'
,p_static_id=>'change-filters'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10010_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5384901703554526)
,p_event_id=>wwv_flow_imp.id(5369618174554497)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5368685348554497)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5385422298554526)
,p_event_id=>wwv_flow_imp.id(5369618174554497)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5369098187554497)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5385926677554527)
,p_event_id=>wwv_flow_imp.id(5369618174554497)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-3'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5368818312554497)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5386436490554527)
,p_event_id=>wwv_flow_imp.id(5369618174554497)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-4'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5369214635554497)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5386970342554527)
,p_event_id=>wwv_flow_imp.id(5369618174554497)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-5'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5369394437554497)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10011
begin
wwv_flow_imp_page.create_page(
 p_id=>10011
,p_name=>'Top Users'
,p_alias=>'TOP-USERS'
,p_page_mode=>'MODAL'
,p_step_title=>'Top Users'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.hour-graph { display: table; width: 100%; }',
'span.hour { display: table-cell; padding: 0; font-size: 11px; text-align: center; min-width: 32px; }',
'span.hour-label { opacity: 0.5; }',
'span.hour-value { display: block; }',
'span.hour { background-color: var(--ut-palette-success); color:  var(--ut-palette-success-contrast); }',
'span.hour.is-null { background-color: var(--ut-component-highlight-background-color); color: var(--ut-component-text-default-color); }',
'span.hour.is-over1k { background-color: var(--ut-palette-primary); color:  var(--ut-palette-primary-contrast); }'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this report and chart to see the users with the most page views for the specified timeframe.</p>',
'<p>Select the reporting timeframe (Default = 1 day) and choose between the report and chart icons at the top of the page.</p>',
'<p>For the interactive report, use the search field, or select the <strong>User</strong> column heading, to select a specific user. You can perform numerous functions by clicking the <strong>Actions</strong> button, such as columns displayed / hidden'
||', rows per page, filter, and so forth. Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5420255535554606)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5420120057554606)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select the_user,',
'    ''<div class="hour-graph">''||',
'        ''<span class="hour''|| case when h00 = 0 then '' is-null'' when h00 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 0</span> <span class="hour-value">''|| ',
'        case when h00 > 999 then to_char((h00/1000),''99999999D0'') ||''k'' else to_char(h00) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h01 = 0 then '' is-null'' when h01 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 1</span> <span class="hour-value">''|| ',
'        case when h01 > 999 then to_char((h01/1000),''99999999D0'') ||''k'' else to_char(h01) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h02 = 0 then '' is-null'' when h02 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 2</span> <span class="hour-value">''|| ',
'        case when h02 > 999 then to_char((h02/1000),''99999999D0'') ||''k'' else to_char(h02) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h03 = 0 then '' is-null'' when h03 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 3</span> <span class="hour-value">''|| ',
'        case when h03 > 999 then to_char((h03/1000),''99999999D0'') ||''k'' else to_char(h03) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h04 = 0 then '' is-null'' when h04 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 4</span> <span class="hour-value">''|| ',
'        case when h04 > 999 then to_char((h04/1000),''99999999D0'') ||''k'' else to_char(h04) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h05 = 0 then '' is-null'' when h05 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 5</span> <span class="hour-value">''|| ',
'        case when h05 > 999 then to_char((h05/1000),''99999999D0'') ||''k'' else to_char(h05) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h06 = 0 then '' is-null'' when h06 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 6</span> <span class="hour-value">''|| ',
'        case when h06 > 999 then to_char((h06/1000),''99999999D0'') ||''k'' else to_char(h06) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h07 = 0 then '' is-null'' when h07 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 7</span> <span class="hour-value">''|| ',
'        case when h07 > 999 then to_char((h07/1000),''99999999D0'') ||''k'' else to_char(h07) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h08 = 0 then '' is-null'' when h08 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 8</span> <span class="hour-value">''|| ',
'        case when h08 > 999 then to_char((h08/1000),''99999999D0'') ||''k'' else to_char(h08) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h09 = 0 then '' is-null'' when h09 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 9</span> <span class="hour-value">''|| ',
'        case when h09 > 999 then to_char((h09/1000),''99999999D0'') ||''k'' else to_char(h09) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h10 = 0 then '' is-null'' when h10 > 999 then '' is-over1k'' end ||''"><span class="hour-label">10</span> <span class="hour-value">''|| ',
'        case when h10 > 999 then to_char((h10/1000),''99999999D0'') ||''k'' else to_char(h10) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h11 = 0 then '' is-null'' when h11 > 999 then '' is-over1k'' end ||''"><span class="hour-label">11</span> <span class="hour-value">''|| ',
'        case when h11 > 999 then to_char((h11/1000),''99999999D0'') ||''k'' else to_char(h11) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h12 = 0 then '' is-null'' when h12 > 999 then '' is-over1k'' end ||''"><span class="hour-label">12</span> <span class="hour-value">''|| ',
'        case when h12 > 999 then to_char((h12/1000),''99999999D0'') ||''k'' else to_char(h12) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h13 = 0 then '' is-null'' when h13 > 999 then '' is-over1k'' end ||''"><span class="hour-label">13</span> <span class="hour-value">''|| ',
'        case when h13 > 999 then to_char((h13/1000),''99999999D0'') ||''k'' else to_char(h13) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h14 = 0 then '' is-null'' when h14 > 999 then '' is-over1k'' end ||''"><span class="hour-label">14</span> <span class="hour-value">''|| ',
'        case when h14 > 999 then to_char((h14/1000),''99999999D0'') ||''k'' else to_char(h14) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h15 = 0 then '' is-null'' when h15 > 999 then '' is-over1k'' end ||''"><span class="hour-label">15</span> <span class="hour-value">''|| ',
'        case when h15 > 999 then to_char((h15/1000),''99999999D0'') ||''k'' else to_char(h15) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h16 = 0 then '' is-null'' when h16 > 999 then '' is-over1k'' end ||''"><span class="hour-label">16</span> <span class="hour-value">''|| ',
'        case when h16 > 999 then to_char((h16/1000),''99999999D0'') ||''k'' else to_char(h16) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h17 = 0 then '' is-null'' when h17 > 999 then '' is-over1k'' end ||''"><span class="hour-label">17</span> <span class="hour-value">''|| ',
'        case when h17 > 999 then to_char((h17/1000),''99999999D0'') ||''k'' else to_char(h17) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h18 = 0 then '' is-null'' when h18 > 999 then '' is-over1k'' end ||''"><span class="hour-label">18</span> <span class="hour-value">''|| ',
'        case when h18 > 999 then to_char((h18/1000),''99999999D0'') ||''k'' else to_char(h18) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h19 = 0 then '' is-null'' when h19 > 999 then '' is-over1k'' end ||''"><span class="hour-label">19</span> <span class="hour-value">''|| ',
'        case when h19 > 999 then to_char((h19/1000),''99999999D0'') ||''k'' else to_char(h19) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h20 = 0 then '' is-null'' when h20 > 999 then '' is-over1k'' end ||''"><span class="hour-label">20</span> <span class="hour-value">''|| ',
'        case when h20 > 999 then to_char((h20/1000),''99999999D0'') ||''k'' else to_char(h20) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h21 = 0 then '' is-null'' when h21 > 999 then '' is-over1k'' end ||''"><span class="hour-label">21</span> <span class="hour-value">''|| ',
'        case when h21 > 999 then to_char((h21/1000),''99999999D0'') ||''k'' else to_char(h21) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h22 = 0 then '' is-null'' when h22 > 999 then '' is-over1k'' end ||''"><span class="hour-label">22</span> <span class="hour-value">''|| ',
'        case when h22 > 999 then to_char((h22/1000),''99999999D0'') ||''k'' else to_char(h22) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h23 = 0 then '' is-null'' when h23 > 999 then '' is-over1k'' end ||''"><span class="hour-label">23</span> <span class="hour-value">''|| ',
'        case when h23 > 999 then to_char((h23/1000),''99999999D0'') ||''k'' else to_char(h23) end ||''</span></span>''||',
'        ''</div>'' hours,',
'        page_events,',
'    median_elapsed,',
'    rows_fetched,',
'    ir_searches,',
'    errors,',
'    most_recent',
'    from (  ',
'    select userid_lc                    as the_user,',
'        count(*)                        as page_events,',
'        median(elap)                    as median_elapsed,',
'        sum(num_rows)                   as rows_fetched,',
'        sum(decode(ir_search,null,0,1)) as ir_searches,',
'        sum(decode(sqlerrm,null,0,1))   as errors,',
'        max(time_stamp)                 as most_recent,',
'        sum(decode(to_char(time_stamp,''HH24''),0,1,0)) h00,',
'        sum(decode(to_char(time_stamp,''HH24''),1,1,0)) h01,',
'        sum(decode(to_char(time_stamp,''HH24''),2,1,0)) h02,',
'        sum(decode(to_char(time_stamp,''HH24''),3,1,0)) h03,',
'        sum(decode(to_char(time_stamp,''HH24''),4,1,0)) h04,',
'        sum(decode(to_char(time_stamp,''HH24''),5,1,0)) h05,',
'        sum(decode(to_char(time_stamp,''HH24''),6,1,0)) h06,',
'        sum(decode(to_char(time_stamp,''HH24''),7,1,0)) h07,',
'        sum(decode(to_char(time_stamp,''HH24''),8,1,0)) h08,',
'        sum(decode(to_char(time_stamp,''HH24''),9,1,0)) h09,',
'        sum(decode(to_char(time_stamp,''HH24''),10,1,0)) h10,',
'        sum(decode(to_char(time_stamp,''HH24''),11,1,0)) h11,',
'        sum(decode(to_char(time_stamp,''HH24''),12,1,0)) h12,',
'        sum(decode(to_char(time_stamp,''HH24''),13,1,0)) h13,',
'        sum(decode(to_char(time_stamp,''HH24''),14,1,0)) h14,',
'        sum(decode(to_char(time_stamp,''HH24''),15,1,0)) h15,',
'        sum(decode(to_char(time_stamp,''HH24''),16,1,0)) h16,',
'        sum(decode(to_char(time_stamp,''HH24''),17,1,0)) h17,',
'        sum(decode(to_char(time_stamp,''HH24''),18,1,0)) h18,',
'        sum(decode(to_char(time_stamp,''HH24''),19,1,0)) h19,',
'        sum(decode(to_char(time_stamp,''HH24''),20,1,0)) h20,',
'        sum(decode(to_char(time_stamp,''HH24''),21,1,0)) h21,',
'        sum(decode(to_char(time_stamp,''HH24''),22,1,0)) h22,',
'        sum(decode(to_char(time_stamp,''HH24''),23,1,0)) h23',
'    from apex_activity_log l',
'    where flow_id = :APP_ID',
'        and time_stamp >= sysdate - ( 1/24/60/60 * :P10011_TIMEFRAME )',
'        and userid is not null',
'    group by userid_lc) x'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5421204889554606)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5421204889554606
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5424934907554630)
,p_db_column_name=>'ERRORS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5422919828554623)
,p_db_column_name=>'HOURS'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Activity by Hour'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5424536087554628)
,p_db_column_name=>'IR_SEARCHES'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'IR Search'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5423752488554625)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5425369118554631)
,p_db_column_name=>'MOST_RECENT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Most_Recent'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5423333047554624)
,p_db_column_name=>'PAGE_EVENTS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Page Events'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5424127553554627)
,p_db_column_name=>'ROWS_FETCHED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Rows Fetched'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5422582693554620)
,p_db_column_name=>'THE_USER'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5428472708554636)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'THE_USER:HOURS:PAGE_EVENTS'
,p_sort_column_1=>'PAGE_EVENTS'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'MOST_RECENT'
,p_sort_direction_2=>'DESC'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5420413964554606)
,p_plug_name=>'Top Users Chart'
,p_static_id=>'top-users-chart'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P10011_VIEW_AS'
,p_plug_display_when_cond2=>'CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(5420512375554606)
,p_region_id=>wwv_flow_imp.id(5420413964554606)
,p_chart_type=>'donut'
,p_height=>'600'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>.02
,p_pie_selection_effect=>'highlight'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function( options ){ ',
'',
'    this.pieSliceLabel = function(dataContext) {',
'        var series_name,',
'            percent = Math.round(dataContext.value/dataContext.totalValue*100);',
'        ',
'        if ( dataContext.seriesData ) {',
'            series_name = dataContext.seriesData.name;',
'        } else {',
'            series_name = ''Other'';',
'        }',
'        return series_name + " " + percent + "% ( " + dataContext.value + " )";',
'    }',
'    ',
'    // Set chart initialization options ',
'    options.dataLabel = pieSliceLabel; ',
'    return options; ',
'}'))
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(5431453941554639)
,p_chart_id=>wwv_flow_imp.id(5420512375554606)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc as userid,',
'       count(*) as page_views',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10011_TIMEFRAME )',
'   and userid     is not null',
' group by userid_lc',
' order by 2'))
,p_ajax_items_to_submit=>'P10011_TIMEFRAME'
,p_series_type=>'donut'
,p_items_value_column_name=>'PAGE_VIEWS'
,p_items_label_column_name=>'USERID'
,p_items_label_rendered=>true
,p_items_label_position=>'outsideSlice'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5420810043554606)
,p_name=>'P10011_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5420255535554606)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5420694676554606)
,p_name=>'P10011_VIEW_AS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5420255535554606)
,p_prompt=>'View As'
,p_source=>'REPORT'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'VIEW_AS_REPORT_CHART'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'number_of_columns', '2',
  'page_action_on_selection', 'SUBMIT')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5420328086554606)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10011_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5430071412554638)
,p_event_id=>wwv_flow_imp.id(5420328086554606)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5420120057554606)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5433428411554642)
,p_event_id=>wwv_flow_imp.id(5420328086554606)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5420120057554606)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10012
begin
wwv_flow_imp_page.create_page(
 p_id=>10012
,p_name=>'Application Error Log'
,p_alias=>'APPLICATION-ERROR-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Error Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of all unexpected errors logged by this application.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back t'
||'o the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5413025927554592)
,p_plug_name=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id,',
'       userid,',
'       time_stamp err_time,',
'       sqlerrm,',
'       sqlerrm_component_type,',
'       sqlerrm_component_name',
'  from apex_activity_log',
' where flow_id = :app_id',
'   and sqlerrm is not null'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5413699368554592)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5413699368554592
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5415730883554599)
,p_db_column_name=>'ERR_TIME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Err Time'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5416107900554601)
,p_db_column_name=>'SQLERRM'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5416945677554603)
,p_db_column_name=>'SQLERRM_COMPONENT_NAME'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5416519729554602)
,p_db_column_name=>'SQLERRM_COMPONENT_TYPE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Context'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5414970167554596)
,p_db_column_name=>'STEP_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5415373219554598)
,p_db_column_name=>'USERID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5419480028554606)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STEP_ID:USERID:ERR_TIME:SQLERRM:SQLERRM_COMPONENT_TYPE:SQLERRM_COMPONENT_NAME:'
,p_sort_column_1=>'ERROR_TIME'
,p_sort_direction_1=>'DESC'
);
end;
/
prompt --application/pages/page_10013
begin
wwv_flow_imp_page.create_page(
 p_id=>10013
,p_name=>'Page Performance'
,p_alias=>'PAGE-PERFORMANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Performance'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the page performance and popularity. The report is ordered by <strong>Weighted Performance</strong> which is calculated by multiplying the Median Elapsed time and number of Page Views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5398951432554559)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5398844287554559)
,p_plug_name=>'Page Performance'
,p_static_id=>'page-performance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id page,',
'    (   select page_name',
'        from apex_application_pages p',
'        where p.page_id = l.step_id',
'            and p.application_id = :app_id ) page_name,',
'    median(elap)                   median_elapsed,',
'    count(*) * median(elap)        weighted_performance,',
'    sum(decode(sqlerrm,null,0,1))  errors,',
'    count(distinct userid)         distinct_users,',
'    count(distinct session_id)     application_sessions,',
'    count(*)                       page_views,',
'    max(elap)                      max_elapsed,',
'    sum(nvl(num_rows,0))           total_rows,',
'    sum(decode(page_mode,''P'',1,0)) partial_page_views,',
'    sum(decode(page_mode,''D'',1,0)) full_page_views,',
'    min(elap)                      min_elapsed,',
'    avg(elap)                      avg_elapsed',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10013_TIMEFRAME )',
'    and userid is not null',
'group by step_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5399438573554559)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5399438573554559
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5403155174554577)
,p_db_column_name=>'APPLICATION_SESSIONS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Application Sessions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5405901247554587)
,p_db_column_name=>'AVG_ELAPSED'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Avg Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5402785769554576)
,p_db_column_name=>'DISTINCT_USERS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Distinct Users'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5402381308554574)
,p_db_column_name=>'ERRORS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5405107560554584)
,p_db_column_name=>'FULL_PAGE_VIEWS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Full Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5403901349554580)
,p_db_column_name=>'MAX_ELAPSED'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Max Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5401569501554572)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5405576112554585)
,p_db_column_name=>'MIN_ELAPSED'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Min Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5400738811554568)
,p_db_column_name=>'PAGE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5401113420554570)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5403504038554578)
,p_db_column_name=>'PAGE_VIEWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5404751792554582)
,p_db_column_name=>'PARTIAL_PAGE_VIEWS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Partial Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5404303180554581)
,p_db_column_name=>'TOTAL_ROWS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Total Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5401971957554573)
,p_db_column_name=>'WEIGHTED_PERFORMANCE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Weighted Performance'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D99'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5410882844554590)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE:PAGE_NAME:MEDIAN_ELAPSED:WEIGHTED_PERFORMANCE:ERRORS:DISTINCT_USERS:APPLICATION_SESSIONS:PAGE_VIEWS'
,p_sort_column_1=>'WEIGHTED_PERFORMANCE'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'PAGE_VIEWS'
,p_sort_direction_2=>'DESC'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5398730895554559)
,p_name=>'P10013_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5398951432554559)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5399017685554559)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10013_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5412438833554591)
,p_event_id=>wwv_flow_imp.id(5399017685554559)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5398844287554559)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10014
begin
wwv_flow_imp_page.create_page(
 p_id=>10014
,p_name=>'Page Views'
,p_alias=>'PAGE-VIEWS'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Views'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the most recent page views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5387670041554528)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5387507756554528)
,p_plug_name=>'Page Views'
,p_static_id=>'page-views'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    step_id||''. ''||(select page_name',
'                    from apex_application_pages p',
'                    where p.page_id = l.step_id',
'                        and p.application_id = :APP_ID) page_name,',
'    userid_lc     user_id,',
'    time_stamp    timestamp,',
'    elap          elapsed,',
'    step_id       page,',
'    decode(page_mode,''P'',''Partial'',''D'',''Full'',page_mode) page_mode,',
'    component_name,',
'    num_rows,',
'    ir_search,',
'    sqlerrm  error',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10014_TIMEFRAME )',
'    and userid is not null',
'    and step_id is not null',
'order by time_stamp desc'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5388182295554528)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5388182295554528
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5391717537554548)
,p_db_column_name=>'COMPONENT_NAME'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5390683810554544)
,p_db_column_name=>'ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5392968130554552)
,p_db_column_name=>'ERROR'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5392541988554550)
,p_db_column_name=>'IR_SEARCH'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'IR Search'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5392182048554549)
,p_db_column_name=>'NUM_ROWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Num Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5390913413554545)
,p_db_column_name=>'PAGE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5391303164554547)
,p_db_column_name=>'PAGE_MODE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5389424016554539)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5390224996554543)
,p_db_column_name=>'TIMESTAMP'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Timestamp'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5389870051554541)
,p_db_column_name=>'USER_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5396616992554556)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:USER_ID:TIMESTAMP:ELAPSED:PAGE_MODE'
,p_sort_column_1=>'TIMESTAMP'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5387420996554528)
,p_name=>'P10014_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5387670041554528)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5387771879554528)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10014_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5398289561554559)
,p_event_id=>wwv_flow_imp.id(5387771879554528)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5387507756554528)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10015
begin
wwv_flow_imp_page.create_page(
 p_id=>10015
,p_name=>'Automations Log'
,p_alias=>'AUTOMATIONS-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Automations Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the automations log.</p>',
'<p>Review logged information about previous automation executions. The log contains start and end timestamps as well as details about processed rows (successful and with errors). Drill down into Messages to see individual messages for processed rows.'
||'</p>',
''))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5434065669554642)
,p_plug_name=>'Automations Log'
,p_static_id=>'automations-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.id,',
'       l.start_timestamp,',
'       a.name automation_name,',
'       l.status,',
'       l.successful_row_count,',
'       l.error_row_count,',
'       (select count(1) from apex_automation_msg_log m where m.automation_log_id = l.id) msg_count,',
'       l.is_job,',
'       l.end_timestamp',
'  from apex_appl_automations a, apex_automation_log l',
' where a.automation_id = l.automation_id',
' and l.application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5434608803554643)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>5434608803554643
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5436620058554664)
,p_db_column_name=>'AUTOMATION_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Automation'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5439032885554672)
,p_db_column_name=>'END_TIMESTAMP'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Ended'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5437880957554668)
,p_db_column_name=>'ERROR_ROW_COUNT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Error Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5435809895554660)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5438608150554670)
,p_db_column_name=>'IS_JOB'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Scheduled'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5438261085554669)
,p_db_column_name=>'MSG_COUNT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Message'
,p_column_link=>'f?p=&APP_ID.:10016:&APP_SESSION.::&DEBUG.:RP,10016:P10016_LOG_ID:#ID#'
,p_column_linktext=>'#MSG_COUNT#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5436247766554662)
,p_db_column_name=>'START_TIMESTAMP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Started'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5437074950554665)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5437474825554666)
,p_db_column_name=>'SUCCESSFUL_ROW_COUNT'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Successful Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5442485216554674)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'START_TIMESTAMP:AUTOMATION_NAME:STATUS:SUCCESSFUL_ROW_COUNT:ERROR_ROW_COUNT:MSG_COUNT'
,p_sort_column_1=>'START_TIMESTAMP'
,p_sort_direction_1=>'DESC'
);
end;
/
prompt --application/pages/page_10016
begin
wwv_flow_imp_page.create_page(
 p_id=>10016
,p_name=>'Log Messages'
,p_alias=>'LOG-MESSAGES'
,p_page_mode=>'MODAL'
,p_step_title=>'Log Messages'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148173399553998)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5443440904554675)
,p_plug_name=>'Automation Execution'
,p_static_id=>'automation-execution'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5445841116554676)
,p_name=>'Messages'
,p_static_id=>'messages'
,p_template=>2103954283454391425
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select message_timestamp,',
'       message,',
'       message_type,',
'       pk_value',
'  from apex_automation_msg_log',
' where automation_log_id = :P10016_LOG_ID'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>50
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5446958752554682)
,p_query_column_id=>2
,p_column_alias=>'MESSAGE'
,p_column_display_sequence=>2
,p_column_heading=>'Message'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5446578103554681)
,p_query_column_id=>1
,p_column_alias=>'MESSAGE_TIMESTAMP'
,p_column_display_sequence=>1
,p_column_heading=>'Timestamp'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_default_sort_dir=>'desc'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5447351657554683)
,p_query_column_id=>3
,p_column_alias=>'MESSAGE_TYPE'
,p_column_display_sequence=>3
,p_column_heading=>'Message Type'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5447703920554684)
,p_query_column_id=>4
,p_column_alias=>'PK_VALUE'
,p_column_display_sequence=>4
,p_column_heading=>'Primary Key Value'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5444221606554675)
,p_name=>'P10016_AUTOMATION_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5443440904554675)
,p_prompt=>'Automation'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5443896710554675)
,p_name=>'P10016_LOG_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5443440904554675)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5444607572554675)
,p_name=>'P10016_START_TIMESTAMP'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5443440904554675)
,p_prompt=>'Started'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5445068658554676)
,p_name=>'P10016_STATUS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5443440904554675)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5445414475554676)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Log Detail'
,p_static_id=>'get-log-detail'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select automation_name,',
'       start_timestamp,',
'       status',
'  into :P10016_AUTOMATION_NAME,',
'       :P10016_START_TIMESTAMP,',
'       :P10016_STATUS',
'  from apex_automation_log',
' where id = :P10016_LOG_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>5445414475554676
);
end;
/
prompt --application/pages/page_10020
begin
wwv_flow_imp_page.create_page(
 p_id=>10020
,p_name=>'Configure Access Control'
,p_alias=>'CONFIGURE-ACCESS-CONTROL'
,p_page_mode=>'MODAL'
,p_step_title=>'Configure Access Control'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'U'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the appropriate choice for any authenticated users.<br> ',
'Selecting <strong>No</strong> makes the application more secure as only specified users can access the application. ',
'However, if your application has a large user community then maintaining users may be onerous, and you may prefer to choose <strong>Yes</strong> and only enter application Administrators, and possibly Contributors.<br>',
'If you select <strong>Yes</strong> then you must also select how users not included in the users list are treated.</p>',
'<p>Select between requiring email addresses and any alphanumeric value for Usernames.<br>',
'Generally, you should set this setting to <strong>E-mail Address</strong> if your application uses (or will be configured to use) a centralized authentication scheme such as Oracle Access Manager, or SSO.</p>',
'<p><em><strong>Note:</strong> This application supports the following 3 access levels: Reader, Contributor, and Administrator.',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'</em></p>'))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5449602411554686)
,p_plug_name=>'Access Control Configuration'
,p_static_id=>'access-control-configuration'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5449746250554686)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5450893951554687)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5449746250554686)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5451215647554688)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5449746250554686)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5451731757554688)
,p_button_id=>wwv_flow_imp.id(5451215647554688)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(5452311055554689)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5452664961554689)
,p_name=>'P10020_ALLOW_OTHER_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5449602411554686)
,p_prompt=>'Any authenticated user may access this application'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' ) = ''ACL_ONLY'' then',
'    return ''N'';',
'else',
'    return ''Y'';',
'end if;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_YES_NO'
,p_grid_label_column_span=>3
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'Choose <strong>No</strong> if all users are defined in the access control list. Choose <strong>Yes</strong> if authenticated users not in the access control list may also use this application.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5453035696554690)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Access Control'
,p_static_id=>'set-access-control'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    if :P10020_ALLOW_OTHER_USERS = ''Y'' then',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ALL_USERS'');',
'    else',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ACL_ONLY'');',
'    end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Access Control settings saved.'
,p_internal_uid=>5453035696554690
);
end;
/
prompt --application/pages/page_10021
begin
wwv_flow_imp_page.create_page(
 p_id=>10021
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page shows a report of the application users and the access level granted.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features.<br>',
'Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>',
'<p>Click the edit icon (yellow pencil) to edit the user details and access level, or to delete the user.</p>',
'<p>Click <strong>Add User</strong>, at the top of the report, to add a new user and their access level.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5453480479554690)
,p_plug_name=>'Manage User Access'
,p_static_id=>'manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select id,',
'   user_name_lc USERNAME,',
'   role_names ACCESS_ROLE',
'from APEX_APPL_ACL_USERS',
'where APPLICATION_ID = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(5454203790554690)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:RP:P10022_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>5454203790554690
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5456365474554701)
,p_db_column_name=>'ACCESS_ROLE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Roles'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5455577591554697)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(5455994714554699)
,p_db_column_name=>'USERNAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Username'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(5457922256554703)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'USERNAME:ACCESS_ROLE'
,p_sort_column_2=>'USERNAME'
,p_sort_direction_2=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5458624457554703)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5453480479554690)
,p_button_name=>'ADD_MULTIPLE_USERS'
,p_static_id=>'add-multiple-users'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Add Multiple Users'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10023:&APP_SESSION.::&DEBUG.:10023::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5459013868554703)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5453480479554690)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:10022::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(5453527974554690)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(5453480479554690)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(5459780218554703)
,p_event_id=>wwv_flow_imp.id(5453527974554690)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(5453480479554690)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10022
begin
wwv_flow_imp_page.create_page(
 p_id=>10022
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS1'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this form to enter users, their email address and set their access level. ',
'The settings defined under <em>Configure Access Control</em> will determine whether the username must be their email address or can be any alphanumeric entry.</p>',
'<p>This application supports the following 3 access levels: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'<p>When editing an existing user you can lock their account which will prevent them from accessing the application.</p>',
'<p><em><strong>Note:</strong>   If using Oracle APEX accounts then users entered here must also be defined as end users by a Workspace Administrator, who can also set their password.</em></p>'))
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5460387161554704)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5460217877554704)
,p_plug_name=>'Form on Manage User Access'
,p_static_id=>'form-on-manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_APPL_ACL_USERS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5461319353554705)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5460387161554704)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5461850155554705)
,p_button_id=>wwv_flow_imp.id(5461319353554705)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5463101111554706)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(5460387161554704)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'NEXT'
,p_button_condition=>'P10022_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5462369483554706)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5460387161554704)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10022_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5462740247554706)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(5460387161554704)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10022_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5463906872554706)
,p_name=>'P10022_APPLICATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_item_source_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_item_default=>'&APP_ID.'
,p_source=>'APPLICATION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5463568693554706)
,p_name=>'P10022_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_item_source_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5464774846554707)
,p_name=>'P10022_ROLE_IDS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_item_source_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_prompt=>'Roles'
,p_source=>'ROLE_IDS'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>When Access Control is enabled, Administrators have the ability to restrict access to certain application features for authenticated users. This application supports the following 3 roles: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create,edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>,in addition to Contributors capability,can also perform configuration of the application.</li>',
'</ul>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5464378890554707)
,p_name=>'P10022_USER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_item_source_plug_id=>wwv_flow_imp.id(5460217877554704)
,p_prompt=>'Username'
,p_source=>'USER_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>255
,p_read_only_when=>'P10022_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(5465916866554712)
,p_validation_name=>'Cannot remove yourself from administrator'
,p_static_id=>'cannot-remove-yourself-from-administrator'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10022_USER_NAME = :APP_USER and',
'    apex_acl.is_role_removed_from_user (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :APP_USER,',
'        p_role_static_id => ''ADMINISTRATOR'',',
'        p_role_ids       => apex_string.split_numbers(',
'                                p_str => case when :REQUEST = ''DELETE'' then',
'                                             null',
'                                         else',
'                                             :P10022_ROLE_IDS',
'                                         end,',
'                                p_sep => '':'') ) then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'You cannot remove administrator role from yourself.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5467116169554713)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5467116169554713
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5466315626554713)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_region_id=>wwv_flow_imp.id(5460217877554704)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Manage User Access'
,p_static_id=>'initialize-form-manage-user-access'
,p_internal_uid=>5466315626554713
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5466714344554713)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(5460217877554704)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Manage User Access'
,p_static_id=>'process-form-manage-user-access'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5466714344554713
);
end;
/
prompt --application/pages/page_10023
begin
wwv_flow_imp_page.create_page(
 p_id=>10023
,p_name=>'Add Multiple Users - Step 1'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-1'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5467560517554713)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5467664595554713)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5469730946554714)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5467560517554713)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5470275420554714)
,p_button_id=>wwv_flow_imp.id(5469730946554714)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5467708653554713)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5467560517554713)
,p_button_name=>'NEXT'
,p_static_id=>'next'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>2086257187394300437
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Next'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-chevron-right'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(5470739207554715)
,p_branch_action=>'f?p=&APP_ID.:10024:&APP_SESSION.::&DEBUG.:RP,10024::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(5467708653554713)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5471536118554715)
,p_name=>'P10023_PRELIM_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5467664595554713)
,p_prompt=>'Usernames'
,p_placeholder=>'Enter usernames here'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>80
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_inline_help_text=>'Enter usernames separated by commas, semicolons, or whitespace. Existing or duplicate usernames will automatically be ignored.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5471120564554715)
,p_name=>'P10023_ROLE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5467664595554713)
,p_prompt=>'Roles'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5471991755554715)
,p_name=>'P10023_USERNAME_FORMAT'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(5467664595554713)
,p_prompt=>'Username Format'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'EMAIL_USERNAME_FORMAT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5473027014554716)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create Collections'
,p_static_id=>'create-collections'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_line      varchar2(32767);',
'    l_emails    apex_t_varchar2;',
'    l_username  varchar2(4000);',
'    l_at        number;',
'    l_dot       number;',
'    l_valid     boolean := true;',
'    l_domain    varchar2(4000);',
'begin',
'    -- create collections',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_VALID'');',
'',
'    -- replace delimiting characters with commas',
'    l_line := :P10023_PRELIM_USERS;',
'    l_line := replace(l_line, chr(10), '' '');',
'    l_line := replace(l_line, chr(13), '' '');',
'    l_line := replace(l_line, chr(9),  '' '');',
'    l_line := replace(l_line, ''<'', '' '');',
'    l_line := replace(l_line, ''>'', '' '');',
'    l_line := replace(l_line, '';'', '' '');',
'    l_line := replace(l_line, '':'', '' '');',
'    l_line := replace(l_line, ''('', '' '');',
'    l_line := replace(l_line, '')'', '' '');',
'    l_line := replace(l_line, '' '', '','');',
'',
'    -- get one comma separated line of emails',
'    for j in 1 .. 1000 loop',
'        if instr(l_line, '',,'') > 0 then',
'            l_line := replace(l_line, '',,'', '','');',
'        else',
'            exit;',
'        end if;',
'    end loop;',
'',
'    -- get an array of emails',
'    l_emails := apex_string.split(l_line, '','');',
'',
'    -- add emails to a collection',
'    l_username := null;',
'    l_domain   := null;',
'    l_at       := 0;',
'    l_dot      := 0;',
'    for j in 1..l_emails.count loop',
'        l_valid    := true;',
'        l_username := upper(trim(l_emails(j)));',
'        l_username := trim(both ''.'' from l_username);',
'        l_username := replace(l_username, '' '', null);',
'        l_username := replace(l_username, chr(10), null);',
'        l_username := replace(l_username, chr(9), null);',
'        l_username := replace(l_username, chr(13), null);',
'        l_username := replace(l_username, chr(49824), null);',
'',
'        if l_username is not null then',
'            if nvl(:P10023_USERNAME_FORMAT,''x'') = ''EMAIL'' then',
'              -- Validate',
'              l_at     := instr(nvl(l_username, ''x''), ''@'');',
'              l_domain := substr(l_username, l_at+1);',
'              l_dot    := instr(l_domain, ''.'');',
'              if l_at < 2 then',
'                  -- invalid email',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_AT_SIGN''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'',
'              if l_dot = 0 and l_valid then',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_DOT''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'            end if;',
'',
'            if l_valid and length(l_username) > 255 then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.USERNAME_TOO_LONG''));',
'                commit;',
'                l_valid := false;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select user_name username',
'                             from APEX_APPL_ACL_USERS',
'                            where user_name = l_username and application_id = :APP_ID)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.ALREADY_IN_ACL''));',
'                    commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select c001',
'                             from apex_collections',
'                            where collection_name = ''ACL_BULK_USER_VALID''',
'                              and c001            = l_username)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.DUPLICATE_USER''));',
'                        commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_VALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => null,',
'                    p_c003            => :P10023_ROLE);',
'                    commit;',
'            end if;',
'',
'        end if;',
'        l_username := null;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(5467708653554713)
,p_internal_uid=>5473027014554716
);
end;
/
prompt --application/pages/page_10024
begin
wwv_flow_imp_page.create_page(
 p_id=>10024
,p_name=>'Add Multiple Users - Step 2'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-2'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-ListView-item .fa {',
'  color: var(--ut-component-text-muted-color);',
'}',
'',
'.a-ListView-item .u-success-text {',
'  color: var(--ut-palette-success) !important;',
'}'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(5150183230554007)
,p_required_patch=>wwv_flow_imp.id(5148063877553998)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5467862832554713)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(5468108006554713)
,p_name=>'Exceptions'
,p_static_id=>'exceptions'
,p_parent_plug_id=>wwv_flow_imp.id(5467906428554713)
,p_template=>2667762537863948531
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-collapsed:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select c001 username, c002 reason',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID''',
'order by 1'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID'''))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>10000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5475320794554729)
,p_query_column_id=>2
,p_column_alias=>'REASON'
,p_column_display_sequence=>2
,p_column_heading=>'Reason'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(5474936565554728)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5468344649554713)
,p_plug_name=>'Hidden Items'
,p_static_id=>'hidden-items'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5478215022554734)
,p_plug_name=>'No Valid Users Exist - Page Info'
,p_static_id=>'no-valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'<p>No valid new users found</p>'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5468214776554713)
,p_plug_name=>'&P10024_VALID_COUNT. Users to Add'
,p_static_id=>'p10024-valid-count-users-to-add'
,p_parent_plug_id=>wwv_flow_imp.id(5467906428554713)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct c001 username',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID''',
'order by 1'))
,p_plug_source_type=>'NATIVE_JQM_LIST_VIEW'
,p_plug_query_num_rows=>10000
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'list_view_features', 'ADVANCED_FORMATTING',
  'text_formatting', '&USERNAME!HTML.')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5477559040554733)
,p_plug_name=>'Valid Users Exist - Page Info'
,p_static_id=>'valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return ''<p>'' ||',
'       apex_lang.message (',
'           ''APEX.FEATURE.ACL.BULK_USER.CREATE_CONFIRM'',',
'           apex_escape.html(:P10024_VALID_COUNT),',
'           apex_escape.html(:P10024_ROLE)',
'       ) ||',
'       ''</p>'';'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5467906428554713)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5479384909554735)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5467862832554713)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(5479841927554735)
,p_button_id=>wwv_flow_imp.id(5479384909554735)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5478962776554734)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(5467862832554713)
,p_button_name=>'PREVIOUS'
,p_static_id=>'previous'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Previous'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'javascript:history.back();'
,p_icon_css_classes=>'fa-chevron-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(5468418458554713)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(5467862832554713)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add Users'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_button_condition_type=>'EXISTS'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5481151814554736)
,p_name=>'P10024_INVALID_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(5468344649554713)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5480373909554735)
,p_name=>'P10024_ROLE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5468344649554713)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select LISTAGG( role_name, '', '')',
'         WITHIN GROUP (ORDER BY role_name) role_name',
'from APEX_APPL_ACL_ROLES',
'where application_id = :APP_ID',
'and instr(:P10023_ROLE, role_id, 1) > 0'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5480727041554736)
,p_name=>'P10024_VALID_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(5468344649554713)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5481506813554736)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Users to Access Control List'
,p_static_id=>'add-users-to-access-control-list'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_user_role_ids apex_application_global.vc_arr2;',
'begin',
'    for c in (  select distinct c001 as username, c003 as user_roles',
'                from   apex_collections',
'                where  collection_name = ''ACL_BULK_USER_VALID'' )',
'    loop',
'         l_user_role_ids := apex_util.string_to_table(c.user_roles);',
'         for i in 1..l_user_role_ids.count loop',
'             apex_acl.add_user_role(p_application_id => :APP_ID, p_user_name => c.username, p_role_id => l_user_role_ids(i));',
'         end loop;',
'    end loop;',
'',
'    apex_collection.delete_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.delete_collection(''ACL_BULK_USER_VALID'');',
'    :P10023_PRELIM_USERS := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(5468418458554713)
,p_process_success_message=>'User(s) added.'
,p_internal_uid=>5481506813554736
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(5481986821554736)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>5481986821554736
);
end;
/
prompt --application/pages/page_10030
begin
wwv_flow_imp_page.create_page(
 p_id=>10030
,p_name=>'About'
,p_alias=>'ABOUT'
,p_step_title=>'About'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(5151437110554018)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(5148734207553998)
,p_protection_level=>'C'
,p_help_text=>'All application help text can be accessed from this page. The links in the "Documentation" region give a much more in-depth explanation of the application''s features and functionality.'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5482816026554737)
,p_plug_name=>'About Page'
,p_static_id=>'about-page'
,p_region_template_options=>'#DEFAULT#:t-ContentBlock--padded:t-ContentBlock--h1:t-ContentBlock--lightBG'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2325543309974442989
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'Text about this application can be placed here.'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
end;
/
prompt --application/pages/page_10031
begin
wwv_flow_imp_page.create_page(
 p_id=>10031
,p_name=>'Help'
,p_alias=>'HELP'
,p_page_mode=>'MODAL'
,p_step_title=>'Help'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(5148734207553998)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(5483569328554738)
,p_plug_name=>'Search Dialog'
,p_static_id=>'search-dialog'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_page in ( select page_title,',
'                       help_text',
'                  from apex_application_pages',
'                 where application_id = :APP_ID',
'                   and page_id = :P10031_PAGE_ID )',
'loop',
'    if l_page.help_text is null then',
'        return ''No help is available for this page.'';',
'    else',
'        return case when substr(l_page.help_text, 1, 3) != ''<p>'' then ''<p>'' end ||',
'               apex_application.do_substitutions(l_page.help_text) ||',
'               case when substr(trim(l_page.help_text), -4) != ''</p>'' then ''</p>'' end;',
'    end if;',
'end loop;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(5483904833554738)
,p_name=>'P10031_PAGE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(5483569328554738)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
