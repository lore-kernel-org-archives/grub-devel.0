Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ki4U1-0001BO-LE
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2008 05:47:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ki4Ty-0001B2-JK
	for grub-devel@gnu.org; Tue, 23 Sep 2008 05:46:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ki4Tw-0001Aq-5F
	for grub-devel@gnu.org; Tue, 23 Sep 2008 05:46:58 -0400
Received: from [199.232.76.173] (port=34822 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ki4Tv-0001An-Ri
	for grub-devel@gnu.org; Tue, 23 Sep 2008 05:46:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:12896)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1Ki4Tv-0002wI-7b
	for grub-devel@gnu.org; Tue, 23 Sep 2008 05:46:55 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1432342tia.10
	for <grub-devel@gnu.org>; Tue, 23 Sep 2008 02:46:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:subject
	:date:mime-version:content-type:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	bh=IHzCRn4MAuJld+DIOuRQ2hbu0+CYtq3g8tcofoINTds=;
	b=v8l4xmEh0GnmogsmreAnuciXm9Hs72++e1GtY/Xk/Ve2BS38xy6vozDz4cuas1Qw9r
	hf/8aEKgEnpMHCOGbI4F7XOcJec0GLxqbMr4Ued/ZJ2cuAsL+xsl+bj/mbdRecmxPcJl
	R/J/kZeIkbp1b1Xh78AQ8u3u+tlpyv8wiwnJw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:subject:date:mime-version:content-type
	:x-priority:x-msmail-priority:x-mailer:x-mimeole;
	b=HDHX6eiOhwxcGOix6OKBwym60O8YxOw2ji7gwWZKVgEIlgq/YvkI55UHGVHCiJyGGd
	OlkhwbssTWebX9RMAm9bdw+zXpvXxbozdFihc9NidCeX1W+7izwxTY0bkkyqUCigEvAc
	0Y0/15w52iAaD57YiKYNs9EorbX7+XkzNkmsM=
Received: by 10.110.14.3 with SMTP id 3mr3649732tin.56.1222163213099;
	Tue, 23 Sep 2008 02:46:53 -0700 (PDT)
Received: from WINSERVER2008 ( [221.219.26.46])
	by mx.google.com with ESMTPS id 22sm445006tim.16.2008.09.23.02.46.50
	(version=SSLv3 cipher=RC4-MD5); Tue, 23 Sep 2008 02:46:51 -0700 (PDT)
Message-ID: <466EF8CFA5904F6F93D061C84247065D@WINSERVER2008>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
Date: Tue, 23 Sep 2008 17:46:40 +0800
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0044_01C91DA4.55DA4620"
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6001.18000
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Compiling error since rev 1850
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
X-List-Received-Date: Tue, 23 Sep 2008 09:46:59 -0000

这是 MIME 格式的多方邮件。

------=_NextPart_000_0044_01C91DA4.55DA4620
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable


    sorry, this is something wrong with the EOL style. if we use the =
proper EOL, i mean the 'LF', this issue will be solved.

svn export --native-eol LF grub2 grub2_dev

----------
y.volta

------=_NextPart_000_0044_01C91DA4.55DA4620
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
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>&nbsp;&nbsp;&nbsp; sorry, this is something wrong =
with the EOL=20
style. if we use the proper EOL, i mean the 'LF', this issue will be=20
solved.</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>svn export --native-eol LF grub2 =
grub2_dev</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT size=3D2>----------</FONT></DIV>
<DIV><FONT size=3D2>y.volta</FONT></DIV>
<DIV><FONT size=3D2></FONT>&nbsp;</DIV></BODY></HTML>

------=_NextPart_000_0044_01C91DA4.55DA4620--



