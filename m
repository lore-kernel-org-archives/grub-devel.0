Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD383606A32C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=DcH593+M;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=atlassian.net header.i=@redhat.atlassian.net header.a=rsa-sha256 header.s=on2rzdmxy7wno73ijmmefdqvd3avvqcn header.b=JoXJFDQT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VOvL7taW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:In-Reply-To:References
	; bh=v7OPeG5AeYj6leu1lrMRPWRwCFZhG0d8QyhtdL8mfyA=; b=DcH593+MjAUFsseK/b+bEL9O
	qQtLykAPHckl1RfJHyPDFRZtkvUlIzctljip3swYxCvwhxOA6aY1RzCB7nqehW8IcmJp+uVv4wXq+
	xglj8zFWXhj74AjPZKyW/iW8VTnEYnCtj4SUCwEHEq3t20qvlFwxP0YZ2TxkMYcknkbkuXpfSB57V
	Y4HlnfIAfPo+HasnoZl4qINNuFftLWEoPQIIr0CvLT110uPbreoNddDYqRDqZMpY9OqEvIwgHYaiF
	cO/+6HFJPJCFM8vbvrtiCCxMeod3pT74gR8BGBvpaNtIZtbsDmNz5t3V8/C0XUFByyxHo5ss/5TXx
	trEbe2qYew==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xZ7dC-0002Ru-L9; Thu, 03 Dec 2026 09:17:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <010001a23c077f10-0f45a58d-656b-4347-964f-a28832e5a0fb-000000@atlassian-bounces.atlassian.net>)
 id 1xZ6aT-0005yH-SE
 for grub-devel@gnu.org; Thu, 03 Dec 2026 08:11:01 -0500
Received: from g175-166.smtp-out.amazonses.com ([216.221.175.166])
 by eggs.gnu.org with esmtps (TLS1.2:RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from
 <010001a23c077f10-0f45a58d-656b-4347-964f-a28832e5a0fb-000000@atlassian-bounces.atlassian.net>)
 id 1xZ6aP-0005Dc-T0
 for grub-devel@gnu.org; Thu, 03 Dec 2026 08:11:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=on2rzdmxy7wno73ijmmefdqvd3avvqcn; d=atlassian.net; t=1796303454;
 i=@redhat.atlassian.net;
 h=References:In-Reply-To:Message-ID:From:To:Reply-To:Subject:Date:MIME-Version:Content-Type;
 bh=OZPznElGykvziZuNvl+Rdgj/ClYqWaIzZemTeOVKu2w=;
 b=JoXJFDQTXcf+TOA8SOqmDsjzjrp9GozM26K3qgo6O/z7tbH7XYJ8Fsfk8iY35Rc3
 gCnWS+uhBiWB6YFa288DcX95RIkSAHoUDl/PuuSn/oKlGvd8Kn4415+DhPRTMJF95r9
 4eetjVYheZNWPjg5BikKR8nnOdrdQSMQeGKgMcDHRhDzzzrDD9z/IdytseOYysmea9G
 spKZVme1Jov1STa/pHkhYv7DFV396XONmKSOM2HWRQnXd4ktj+f/hHnPJpVOFg/3SiG
 8J8EkGsqdrgY+nbCTcJbNHsSJeFJWTC1vQ4+3E1LXfkWRtVgtU9QoR/RzI0B1F5b/ve
 UJeKk04WvA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796303454;
 h=References:In-Reply-To:Message-ID:Feedback-ID:From:To:Reply-To:Subject:Date:MIME-Version:Content-Type;
 bh=OZPznElGykvziZuNvl+Rdgj/ClYqWaIzZemTeOVKu2w=;
 b=VOvL7taWX+2MzIwLFcndyC7ZVNE63roSot7NmVBDn9lmP42AH72FiS2E/WzvWQv5
 Uu2Ql0U4F9dvdvmIYaABuL8cnKIUkfLog9Yuwc0MZ3SDmuJ2OR8bC/NuFhJobTE4kWl
 SkqpWBCzefIx/WfgXDubZAstHQqNkqy/roxSIngs=
X-Jira-Fingerprint: f4e5ceb776cad7806d559a4c95d1e63341619407d465228f3a2311ce08b41a68
X-Atl-Ari: ari:cloud:jira-servicedesk::site/2b9e35e3-6bd3-4cec-b838-f4249ee02432
References: <JIRA.7665791.1796273775000@Atlassian.JIRA>
 <JIRA.7665791.1796273775136@fa7fe622c83d>
In-Reply-To: <JIRA.7665791.1796273775000@Atlassian.JIRA>
X-Atl-Po-Triggerid: ari:cloud:post-office::trigger/jsm-cn-public-comment-added/a7f73d08e804daf5cbd8ca9cbe7c0125267d03634d7a895c3414d42a4f298ef6
X-Atl-Po-Messageinstanceid: a569815281442a117b00a62c506ede5e362dbdef739617998f16d556a05cfddc_prod-east
X-Atl-Po-Team: ari:cloud:identity::team/0cf5e097-c410-4c4b-9c2b-52434d1c8919
Message-ID: <010001a23c077f10-0f45a58d-656b-4347-964f-a28832e5a0fb-000000@email.amazonses.com>
Feedback-ID: ip.0f2fa25c:la.jira.PO-jsm-cn-public-comment-added:1.us-east-1.qR2QuL7RnaYmnRfmKmdGlkgzZ+MHWEm101rQenX9XjE=:AmazonSES
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: =?UTF-8?Q?PSIRTSUPT-32249_=5BSECURITY=5D_Three_unr?=
 =?UTF-8?Q?eported_heap_OOB_vulnerabilities_in_nilf?=
 =?UTF-8?Q?s2/f2fs/erofs_filesystem_parsers_?=
 =?UTF-8?Q?=E2=80=94_GRUB_2=2E17_dev_=28commit_7aa2?= =?UTF-8?Q?8608=29?=
Date: Thu, 3 Dec 2026 13:10:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-SES-Outgoing: 2026.12.03-216.221.175.166
Received-SPF: pass client-ip=216.221.175.166;
 envelope-from=010001a23c077f10-0f45a58d-656b-4347-964f-a28832e5a0fb-000000@atlassian-bounces.atlassian.net;
 helo=g175-166.smtp-out.amazonses.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:17:51 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Marco Benatto via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marco Benatto <jira@redhat.atlassian.net>
Content-Type: multipart/mixed; boundary="===============4296588732634804083=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4296588732634804083==
Content-Type: multipart/alternative;
 boundary="--_NmP-bbb4fcaf31a227c2-Part_1"

----_NmP-bbb4fcaf31a227c2-Part_1
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=E2=80=94-=E2=80=94-=E2=80=94-=E2=80=94

Reply above this line.



Marco Benatto commented:

Hello,

thanks for the contact. Please allow us =
sometime to go through it and as soon as possible we=E2=80=99ll be =
providing an update.

Thanks,



View request: https://redhat.atlassian.=
net/servicedesk/customer/portal/68/PSIRTSUPT-32249?token=3DeyJ0eXAiOiJKV1Qi=
LCJhbGciOiJIUzI1NiJ9.eyJ0Z3QiOiJhbm9ueW1vdXMtbGluayIsInFzaCI6ImNjN2ZmNjFmMT=
ZmNjhkYjc2NGE3YzM1MDI1OWYyOWI2YjllMjQ3MTk3ZWY2Mzg2ZWVjOTYxZjY3OGM5NjA1YzEiL=
CJpc3MiOiJzZXJ2aWNlZGVzay1qd3QtdG9rZW4taXNzdWVyIiwiY29udGV4dCI6eyJ1c2VyIjoi=
MjE0ODYyIiwiaXNzdWUiOiJQU0lSVFNVUFQtMzIyNDkifSwiZXhwIjoxNzk4NzIyNjUzLCJpYXQ=
iOjE3OTYzMDM0NTN9.LKl_2QSw4RigPuFpJJ9uNmcWnt5qPGk60loyAdSLcJI&sda_source=3D=
notification-email

Turn off this request's notifications: https://redhat.=
atlassian.net/servicedesk/customer/portal/68/PSIRTSUPT-32249/unsubscribe?=
jwt=3DeyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0Z3QiOiJhbm9ueW1vdXMtbGluayIs=
InFzaCI6IjI4ZTI0ZWNjYzk0NGFlZmZmM2Y2MjJhMmRkMzA5ZDQ5ZGJhMmZjZjNmZGFiMGFiZDZ=
mYzhiODE5NmNiOTRhNDEiLCJpc3MiOiJzZXJ2aWNlZGVzay1qd3QtdG9rZW4taXNzdWVyIiwiY2=
9udGV4dCI6eyJ1c2VyIjoicW06N2FiOTU3YjEtYzJjNi00ODU0LTgzNjktZmVhYTZiOWMzNDQyO=
mVjZjkyNzJhLTg5ZDAtNDdmOS1hNDdkLWZlZGE3NTZjOTVkOCIsImlzc3VlIjoiUFNJUlRTVVBU=
LTMyMjQ5In0sImV4cCI6MTc5ODcyMjY1MywiaWF0IjoxNzk2MzAzNDUzfQ.=
HX5zzlunwXPi3RFAHwJ6vunC9AmLCd9Hd1HmI3jIi38

This is shared with =
sakithlomitha16@gmail.com, distros@vs.openwall.org, grub-devel@gnu.org, and=
 secalert@redhat.com

------------------------------
Powered by Jira Service Management
https://www.atlassian.=
com/software/jira/service-desk/powered-by?utm_medium=3Djira-in-product&utm_=
source=3Djira_service_desk_email_footer&utm_content=3Dredhat

----_NmP-bbb4fcaf31a227c2-Part_1
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html>
<div><!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w=
3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns=3D"http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dutf-8">
  <meta name=3D"viewport" content=3D"width=3Ddevice-width, initial-scale=3D=
1.0">
  <base href=3D"https://redhat.atlassian.net">
 </head>
 <body style=3D"color: #333333; font-family: Arial, sans-serif; font-size: =
14px; line-height: 1.400">
  <script type=3D"application/ld+json">{"@context":"http://schema.org","typ=
e":"EmailMessage","description":"View request","potentialAction":{"@type":"=
ViewAction","target":"https://redhat.atlassian.net/servicedesk/customer/por=
tal/68/PSIRTSUPT-32249?token=3DeyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0Z3Q=
iOiJhbm9ueW1vdXMtbGluayIsInFzaCI6ImNjN2ZmNjFmMTZmNjhkYjc2NGE3YzM1MDI1OWYyOW=
I2YjllMjQ3MTk3ZWY2Mzg2ZWVjOTYxZjY3OGM5NjA1YzEiLCJpc3MiOiJzZXJ2aWNlZGVzay1qd=
3QtdG9rZW4taXNzdWVyIiwiY29udGV4dCI6eyJ1c2VyIjoiMjE0ODYyIiwiaXNzdWUiOiJQU0lS=
VFNVUFQtMzIyNDkifSwiZXhwIjoxNzk4NzIyNjUzLCJpYXQiOjE3OTYzMDM0NTN9.LKl_2QSw4R=
igPuFpJJ9uNmcWnt5qPGk60loyAdSLcJI&sda_source=3Dnotification-email-action","=
name":"View request"},"publisher":{"@type":"Organization","name":"Atlassian=
","url":"https://www.atlassian.com"}}</script>
  <div class=3D"jsd-reply-marker" style=3D"color: #999999">=E2=80=94-=E2=80=
=94-=E2=80=94-=E2=80=94</div>
  <div class=3D"jsd-reply-marker-hint" style=3D"color: #999999; margin-bott=
om: 30px">Reply above this line.</div>
  <div class=3D"jsd-message-content" style=3D"margin-bottom: 30px">
   <div class=3D"jsd-activity-item-content">
    <p>Marco Benatto commented:</p>
    <p>Hello,</p>
    <p>thanks for the contact. Please allow us sometime to go through it an=
d as soon as possible we=E2=80=99ll be providing an update.</p>
    <p>Thanks,</p>
   </div>
  </div>
  <p><a class=3D"jsd-issue-link" href=3D"https://redhat.atlassian.net/servi=
cedesk/customer/portal/68/PSIRTSUPT-32249?token=3DeyJ0eXAiOiJKV1QiLCJhbGciO=
iJIUzI1NiJ9.eyJ0Z3QiOiJhbm9ueW1vdXMtbGluayIsInFzaCI6ImNjN2ZmNjFmMTZmNjhkYjc=
2NGE3YzM1MDI1OWYyOWI2YjllMjQ3MTk3ZWY2Mzg2ZWVjOTYxZjY3OGM5NjA1YzEiLCJpc3MiOi=
JzZXJ2aWNlZGVzay1qd3QtdG9rZW4taXNzdWVyIiwiY29udGV4dCI6eyJ1c2VyIjoiMjE0ODYyI=
iwiaXNzdWUiOiJQU0lSVFNVUFQtMzIyNDkifSwiZXhwIjoxNzk4NzIyNjUzLCJpYXQiOjE3OTYz=
MDM0NTN9.LKl_2QSw4RigPuFpJJ9uNmcWnt5qPGk60loyAdSLcJI&amp;sda_source=3Dnotif=
ication-email" style=3D"color: #3572b0; text-decoration: none">View request=
</a> <span class=3D"jsd-link-separator" style=3D"padding: 0 10px">=C2=B7</s=
pan> <a class=3D"jsd-unsubscribe-link" href=3D"https://redhat.atlassian.net=
/servicedesk/customer/portal/68/PSIRTSUPT-32249/unsubscribe?jwt=3DeyJ0eXAiO=
iJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0Z3QiOiJhbm9ueW1vdXMtbGluayIsInFzaCI6IjI4ZTI=
0ZWNjYzk0NGFlZmZmM2Y2MjJhMmRkMzA5ZDQ5ZGJhMmZjZjNmZGFiMGFiZDZmYzhiODE5NmNiOT=
RhNDEiLCJpc3MiOiJzZXJ2aWNlZGVzay1qd3QtdG9rZW4taXNzdWVyIiwiY29udGV4dCI6eyJ1c=
2VyIjoicW06N2FiOTU3YjEtYzJjNi00ODU0LTgzNjktZmVhYTZiOWMzNDQyOmVjZjkyNzJhLTg5=
ZDAtNDdmOS1hNDdkLWZlZGE3NTZjOTVkOCIsImlzc3VlIjoiUFNJUlRTVVBULTMyMjQ5In0sImV=
4cCI6MTc5ODcyMjY1MywiaWF0IjoxNzk2MzAzNDUzfQ.HX5zzlunwXPi3RFAHwJ6vunC9AmLCd9=
Hd1HmI3jIi38" style=3D"color: #3572b0; text-decoration: none">Turn off this=
 request's notifications</a></p>
  <p class=3D"jsd-request-sharedwith" style=3D"color: #707070; font-size: 1=
2px">This is shared with sakithlomitha16@gmail.com, distros@vs.openwall.org=
, grub-devel@gnu.org, and secalert@redhat.com.</p>
  <!--
<div style=3D"background-color: #fff3cd; border: 1px solid #ffeeba; border-=
left: 4px solid #f0ad4e; color: #856404; padding: 10px 14px; margin: 14px 0=
; border-radius: 4px; font-family: -apple-system, BlinkMacSystemFont, 'Sego=
e UI', Roboto, Helvetica, Arial, sans-serif; font-size: 12px; line-height: =
1.5;">
    <strong>=E2=9A=A0=EF=B8=8F SHARED REQUEST NOTICE:</strong> Replies to t=
his email thread are added to this ticket and distributed to all participan=
ts included on this request. Modifying email To/Cc headers does not add or =
remove participants from the ticket. To remove, add, or restore participant=
s, please request the assigned Product Security handler to update the ticke=
t directly. For confidential/encrypted communication, use our <a href=3D"ht=
tps://access.redhat.com/security/team/contact" style=3D"color: #533f03; fon=
t-weight: bold; text-decoration: underline;">Product Security OpenPGP key</=
a> or initiate a separate private channel.
</div>
-->
  <p><a class=3D"jsd-servicedesk-link" href=3D"https://www.atlassian.com/so=
ftware/jira/service-desk/powered-by?utm_medium=3Djira-in-product&amp;utm_so=
urce=3Djira_service_desk_email_footer&amp;utm_content=3Dredhat" style=3D"co=
lor: #707070; font-size: 12px; text-decoration: none">Powered by Jira Servi=
ce Management</a></p>
  <div style=3D"visibility: hidden; opacity: 0; font-size: 1px; display: no=
ne; width:0; max-height: 0; overflow: hidden">Sent on December 3, 2026 1:10=
:53 PM GMT</div>
 <img alt=3D"" src=3D"https://use1-track.atlassian.com/CI0/010001a23c077f10=
-0f45a58d-656b-4347-964f-a28832e5a0fb-000000/ZwoqtIghIc-xLWDzILH5C_e_7OQ6lx=
IYcrXJcuSgOi8=3D452" style=3D"display: none; width: 1px; height: 1px;">
</body>
</html></div>
----_NmP-bbb4fcaf31a227c2-Part_1--


--===============4296588732634804083==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4296588732634804083==--

