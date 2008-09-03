Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KakQf-0006ts-3A
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 00:57:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KakQc-0006tX-Gb
	for grub-devel@gnu.org; Wed, 03 Sep 2008 00:57:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KakQY-0006sr-WC
	for grub-devel@gnu.org; Wed, 03 Sep 2008 00:57:13 -0400
Received: from [199.232.76.173] (port=46213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KakQY-0006so-Lb
	for grub-devel@gnu.org; Wed, 03 Sep 2008 00:57:10 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:3878)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KakQX-0003D8-RR
	for grub-devel@gnu.org; Wed, 03 Sep 2008 00:57:10 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1582485tia.10
	for <grub-devel@gnu.org>; Tue, 02 Sep 2008 21:57:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to
	:in-reply-to:subject:date:mime-version:content-type:x-priority
	:x-msmail-priority:x-mailer:x-mimeole;
	bh=gap59/sD7qeJJHEEnLWDVpzU6ksP/dBsNVEmt29ufWs=;
	b=OrjYuXQIISkaqXgMDXbSWkd9cRVYmpQz0HJQTfjdSB64v/FcrvyHmsaYmKCFuA0jgW
	teU/BqT+9bKeWhb5e6QXUPZJIkkdoRCEyXwOZQ/dRxdcKWg5SwMFKo1ROk/nrO77uS5H
	BawEG3dbHLXRJxu8tQQpWQxLEnjgkM6WAHKhE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:in-reply-to:subject:date:mime-version
	:content-type:x-priority:x-msmail-priority:x-mailer:x-mimeole;
	b=H4k/rlUN0Ab8I2EGrBP5OMGMctIKDMfK6KUoDkVBVwCtFTHUnEl8E5Q9lcBxRgkHwk
	t9UfY3tYQ9NVv1ZisdFpSTORWIQJPl7jGhLEYaX9CV+zrdgaQQlnQv9ICGyck6yhLd/o
	8JK1jDHKTr4xujheRk0toItLmcm1RGRebo5jI=
Received: by 10.110.105.10 with SMTP id d10mr10634474tic.52.1220417827892;
	Tue, 02 Sep 2008 21:57:07 -0700 (PDT)
Received: from WINSERVER2008 ( [221.218.25.240])
	by mx.google.com with ESMTPS id a14sm2892083tia.0.2008.09.02.21.57.05
	(version=SSLv3 cipher=RC4-MD5); Tue, 02 Sep 2008 21:57:06 -0700 (PDT)
Message-ID: <62F4EE6C50AF480CB6A355CDE1B0A632@WINSERVER2008>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
In-Reply-To: 20080902200339.5277c207@gibibit.com
Date: Wed, 3 Sep 2008 12:56:41 +0800
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0011_01C90DC4.82C501B0"
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6001.18000
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Can LUA e coming with future Grub2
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
X-List-Received-Date: Wed, 03 Sep 2008 04:57:14 -0000

这是 MIME 格式的多方邮件。

------=_NextPart_000_0011_01C90DC4.82C501B0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable

For the Grub2 internal script engine, yes, it is little. but need more =
work to be improved. About the size, i think, Lua can be a replacement =
if this lua.mod is available at runtime. at the same time, why not load =
gziped mod file from disk? this will reduce the size of lua module: =
100,436 bytes -> 49,766.

But the benifit of using Lua, i think, is for graphic menu. the gfxmenu =
uses a strange script engine, it is hard to learn for a common user; but =
the Lua, it is easy. ;-)=20


So, it is good to have lua support in Grub2.


----------------------
Y.Volta




------=_NextPart_000_0011_01C90DC4.82C501B0
Content-Type: text/html;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Dgb2312">
<META content=3D"MSHTML 6.00.6001.18000" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=3D#ffffff>
<DIV><FONT size=3D2>For the Grub2 internal script engine, yes, it is =
little. but=20
need more work to be improved. About the size, i think, Lua can be a =
replacement=20
if this lua.mod is available at runtime. at the same time, why not load =
gziped=20
mod file from disk? this will reduce the size of lua module: 100,436 =
bytes -&gt;=20
49,766.</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>But the benifit of using Lua, i think, is for =
graphic menu.=20
the gfxmenu uses a strange script engine, it is hard to learn for a =
common user;=20
but the Lua, it is easy. ;-) </FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV>&nbsp;</DIV>
<DIV><FONT size=3D2>So, it is good to have lua support in =
Grub2.</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>----------------------</FONT></DIV>
<DIV><FONT size=3D2>Y.Volta</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV></BODY></HTML>

------=_NextPart_000_0011_01C90DC4.82C501B0--



