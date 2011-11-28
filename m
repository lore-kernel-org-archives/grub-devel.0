Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RUxDL-00039N-0P
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2011 04:09:27 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59866)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RUxDE-00038m-1b
	for grub-devel@gnu.org; Mon, 28 Nov 2011 04:09:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RUxD9-0004wV-PM
	for grub-devel@gnu.org; Mon, 28 Nov 2011 04:09:19 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:51860)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RUxD9-0004wD-Gk
	for grub-devel@gnu.org; Mon, 28 Nov 2011 04:09:15 -0500
Received: by qyg14 with SMTP id 14so1385917qyg.0
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 01:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=3BVhq9XY6n2sglvc6ue5Bbep/MiKMVn7VwqI0FKSbeQ=;
	b=ahMjX9FduHh/vsRYewMamJzRSwb7unTnOCCusFE/jVs//31xJ/PZXbBFSxTsapMQLl
	kXv8OpQ92YanbmgM6e/ANoBTBpyG1bQ1v7YF/sr46sVefPuXq8LjZTxeRcu7pbG7ja8v
	UksNSWhWXnZct5wpxtHa/ky2Ft1wr00sduWOs=
Received: by 10.229.72.81 with SMTP id l17mr4641519qcj.113.1322471354395; Mon,
	28 Nov 2011 01:09:14 -0800 (PST)
MIME-Version: 1.0
Received: by 10.229.214.68 with HTTP; Mon, 28 Nov 2011 01:08:54 -0800 (PST)
From: Lukas Anzinger <l.anzinger@gmail.com>
Date: Mon, 28 Nov 2011 10:08:54 +0100
Message-ID: <CACB1AetQQ26zYAJJVTsKmzhdXz1kYsJCQpEjZvYKbyFPYFiseA@mail.gmail.com>
Subject: Remove the usage of "local" in scripts introduces a small bug in
	"version_test_gt()"
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Mon, 28 Nov 2011 09:09:25 -0000

Hi,

it looks to me that the patch which removes the usage of "local" in
scripts (http://lists.gnu.org/archive/html/grub-devel/2011-11/msg00037.html)
introduces a bug in the function version_test_gt() in the file
util/grub-mkconfig_lib.in:

The variable $cmp is set to "gt" or "ge", however,
$version_test_gt_cmp is used instead and the case has no effect.

This patch should fix it:

--- a/util/grub-mkconfig_lib.in	2011-11-28 09:42:11.000000000 +0100
+++ b/util/grub-mkconfig_lib.in	2011-11-28 10:00:00.000000000 +0100
@@ -198,8 +198,8 @@
   fi
   case "$version_test_gt_a:$version_test_gt_b" in
     *.old:*.old) ;;
-    *.old:*) version_test_gt_a="`echo -n "$version_test_gt_a" | sed
-e 's/\.old$//'`" ; cmp=gt ;;
-    *:*.old) version_test_gt_b="`echo -n "$version_test_gt_b" | sed
-e 's/\.old$//'`" ; cmp=ge ;;
+    *.old:*) version_test_gt_a="`echo -n "$version_test_gt_a" | sed
-e 's/\.old$//'`" ; version_test_gt_cmp=gt ;;
+    *:*.old) version_test_gt_b="`echo -n "$version_test_gt_b" | sed
-e 's/\.old$//'`" ; version_test_gt_cmp=ge ;;
   esac
   version_test_numeric "$version_test_gt_a" "$version_test_gt_cmp"
"$version_test_gt_b"
   return "$?"

I noticed the problem when I tried to apply the patch
"dpkg_version_comparison.patch" from Debian.

Maybe someone should take a look at the other variables ...

Regards,

Lukas

