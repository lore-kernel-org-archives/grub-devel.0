Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld0h2-0002kz-Aq
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 06:15:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld0h0-0002k9-0N
	for grub-devel@gnu.org; Fri, 27 Feb 2009 06:15:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld0gy-0002iH-4O
	for grub-devel@gnu.org; Fri, 27 Feb 2009 06:15:45 -0500
Received: from [199.232.76.173] (port=60686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld0gx-0002i6-So
	for grub-devel@gnu.org; Fri, 27 Feb 2009 06:15:43 -0500
Received: from rv-out-0708.google.com ([209.85.198.250]:50515)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bique.alexandre@gmail.com>) id 1Ld0gx-0004vi-Bc
	for grub-devel@gnu.org; Fri, 27 Feb 2009 06:15:43 -0500
Received: by rv-out-0708.google.com with SMTP id f25so1151143rvb.6
	for <grub-devel@gnu.org>; Fri, 27 Feb 2009 03:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=hdW/vJuCH82+CcfYlVXLD/kU/tHDOyGw/7q9pjpvkY4=;
	b=Ui6bVwboazTRD/GziUiEjmZhPu63BtBiVaZfYJCisdSJOHka5szPGb20cx1Rmnn8/P
	2Zq4Jk7gSDQ3Gy/Zmv8j/Y17pNOBR4+Io3IrgWlHKl+nyd0GaTPU7l9Z1JPeT9+DrvEp
	xZn2FLDo8WX6gM423pbygjKyLJJen0KPihH+A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=PQiwoxCgmsUTZjy/8HPaFfQEbtN1nwPW3XIgmU1hSdWs9fDxfsgblQ53o8Q8+IUapJ
	/nuklKG2Y89xkiYl2GtnS6izI/NYCWvy2QFctKmmilVwhRV6BYZNR7o+gp+88E5shRyf
	ko7/fO3+W02yXp95ailmL4Z4R/LGX2MMyMsnA=
MIME-Version: 1.0
Received: by 10.142.132.2 with SMTP id f2mr1212450wfd.261.1235733341991; Fri, 
	27 Feb 2009 03:15:41 -0800 (PST)
Date: Fri, 27 Feb 2009 11:15:41 +0000
Message-ID: <5d3bb3090902270315l2e9c960fi2f23b51016832eb8@mail.gmail.com>
From: Alexandre Bique <bique.alexandre@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd179c4e2f4e50463e4964b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] grub-setup, wrong core_path_dev
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Feb 2009 11:15:46 -0000

--000e0cd179c4e2f4e50463e4964b
Content-Type: multipart/alternative; boundary=000e0cd179c4e2f4dd0463e49649

--000e0cd179c4e2f4dd0463e49649
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

Here is a patch to fix core_path_dev path, because it should depends on the
--directory parameters.

Thank you.
-- 
Alexandre Bique

--000e0cd179c4e2f4dd0463e49649
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,<br><br>Here is a patch to fix core_path_dev path, because it should depends on the --directory parameters.<br clear="all"><br>Thank you.<br>-- <br>Alexandre Bique<br>

--000e0cd179c4e2f4dd0463e49649--
--000e0cd179c4e2f4e50463e4964b
Content-Type: application/octet-stream; 
	name="grub2-fix-grub-setup-directory.patch"
Content-Disposition: attachment; 
	filename="grub2-fix-grub-setup-directory.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frorog4h0

SW5kZXg6IHV0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMNCj09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0NCi0tLSB1dGlsL2kz
ODYvcGMvZ3J1Yi1zZXR1cC5jCShyZXZpc2lvbiAyMDAxKQ0KKysrIHV0aWwvaTM4Ni9wYy9ncnVi
LXNldHVwLmMJKHdvcmtpbmcgY29weSkNCkBAIC0zNzMsNyArMzczLDcgQEANCiAgIAogICAvKiBN
YWtlIHN1cmUgdGhhdCBHUlVCIHJlYWRzIHRoZSBpZGVudGljYWwgaW1hZ2UgYXMgdGhlIE9TLiAg
Ki8KICAgdG1wX2ltZyA9IHhtYWxsb2MgKGNvcmVfc2l6ZSk7Ci0gIGNvcmVfcGF0aF9kZXYgPSBn
cnViX3V0aWxfZ2V0X3BhdGggKERFRkFVTFRfRElSRUNUT1JZLCBjb3JlX2ZpbGUpOworICBjb3Jl
X3BhdGhfZGV2ID0gZ3J1Yl91dGlsX2dldF9wYXRoIChkaXIsIGNvcmVfZmlsZSk7CiAgIAogICAv
KiBJdCBpcyBhIEdvb2QgVGhpbmcgdG8gc3luYyB0d28gdGltZXMuICAqLwogICBzeW5jICgpOwo=
--000e0cd179c4e2f4e50463e4964b--


