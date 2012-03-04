Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4G47-0006y5-Sl
	for mharc-grub-devel@gnu.org; Sun, 04 Mar 2012 13:21:51 -0500
Received: from eggs.gnu.org ([208.118.235.92]:36194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S4G45-0006xe-SI
	for grub-devel@gnu.org; Sun, 04 Mar 2012 13:21:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S4G44-0001Uc-6Y
	for grub-devel@gnu.org; Sun, 04 Mar 2012 13:21:49 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:45813)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S4G43-0001U5-V8
	for grub-devel@gnu.org; Sun, 04 Mar 2012 13:21:48 -0500
Received: by obbta14 with SMTP id ta14so3562404obb.0
	for <grub-devel@gnu.org>; Sun, 04 Mar 2012 10:21:45 -0800 (PST)
Received-SPF: pass (google.com: domain of the.ridikulus.rat@gmail.com
	designates 10.60.29.10 as permitted sender)
	client-ip=10.60.29.10; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	the.ridikulus.rat@gmail.com designates 10.60.29.10 as permitted
	sender) smtp.mail=the.ridikulus.rat@gmail.com;
	dkim=pass header.i=the.ridikulus.rat@gmail.com
Received: from mr.google.com ([10.60.29.10])
	by 10.60.29.10 with SMTP id f10mr1347725oeh.32.1330885305244 (num_hops
	= 1); Sun, 04 Mar 2012 10:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=Q8kED5zweD6FQjuyl0UE/qWgAe83BvINxuAZWURmvCo=;
	b=ewJH+tcaxQDS9Z0EVePFwLMLr4olj87u3MZ3txJ06mGZJjuZQkLqKu4VzBEOXTANc5
	oDPffaoJ0wbZ7kzW+/hGIcvF6jkRXCvc/6nGABXIBms17U4/X3oAPdLZqSqr6cWGCQAv
	nIbgpoBh1Tq+E43+Qqxj1npBWDMJPPrhEWPgbqnAv/7VOnVPlVaQIoOKxSvJnvh/0eC9
	o5NBJh04czoqI5YH5O+hyIt1Ug0r5yXU4HOwVGq7wYeSI2/vOvt1fD6lmjN8OIAXOLIf
	T6l9SGcjEEe++ki+p/Pr4iIJuj38sEWu4UN75BdDSlImnJ99pYmuq2h3Yl3WTuJwcMoN
	Hf2A==
Received: by 10.60.29.10 with SMTP id f10mr1223133oeh.32.1330885305191; Sun,
	04 Mar 2012 10:21:45 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.183.69 with HTTP; Sun, 4 Mar 2012 10:21:25 -0800 (PST)
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Sun, 4 Mar 2012 23:51:25 +0530
Message-ID: <CAMPnHXxrc5EWADJRsfBJGVGDOTO8+148T4JqRDdn39HM1W7y5A@mail.gmail.com>
Subject: patch to fix lua grub-extras for mainline r4109
To: grub-devel <grub-devel@gnu.org>, 
	=?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Mar 2012 18:21:51 -0000

Hi,
    Attached patch fixes "too few arguments" error during compile of
grub_lib.c in lua grub-extras.

Compile error -

/media/Source_Codes/Source_Codes/Boot_Managers/ALL/grub/Source__GIT_BZR/grub__GIT_BZR/grub-core/contrib/lua/grub_lib.c:
In function 'grub_lua_add_menu':
/media/Source_Codes/Source_Codes/Boot_Managers/ALL/grub/Source__GIT_BZR/grub__GIT_BZR/grub-core/contrib/lua/grub_lib.c:469:7:
error: too few arguments to function 'grub_normal_add_menu_entry'
/media/Source_Codes/Source_Codes/Boot_Managers/ALL/grub/Source__GIT_BZR/grub__GIT_BZR/include/grub/normal.h:122:1:
note: declared here
make[3]: *** [contrib/lua/lua_module-grub_lib.o] Error 1

Patch below -

diff --git a/grub_lib.c b/grub_lib.c
index 9014320..055d620 100644
--- a/grub_lib.c
+++ b/grub_lib.c
@@ -466,7 +466,7 @@ grub_lua_add_menu (lua_State *state)
       if (! p)
 	return push_result (state);

-      grub_normal_add_menu_entry (n, args, NULL, NULL, NULL, NULL, p, 0);
+      grub_normal_add_menu_entry (n, args, NULL, NULL, NULL, NULL, NULL, p, 0);
     }
   else
     {

Please apply it. Thanks in advance.

Regards.

Keshav

