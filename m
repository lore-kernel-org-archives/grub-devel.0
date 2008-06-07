Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K53Ip-0001M3-Qk
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 14:38:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K53Im-0001K7-NK
	for grub-devel@gnu.org; Sat, 07 Jun 2008 14:38:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K53Ik-0001Ja-DD
	for grub-devel@gnu.org; Sat, 07 Jun 2008 14:38:07 -0400
Received: from [199.232.76.173] (port=58257 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K53Ik-0001JS-A6
	for grub-devel@gnu.org; Sat, 07 Jun 2008 14:38:06 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:60854)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K53Ik-0004Ak-22
	for grub-devel@gnu.org; Sat, 07 Jun 2008 14:38:06 -0400
Received: by ti-out-0910.google.com with SMTP id u5so451256tia.10
	for <grub-devel@gnu.org>; Sat, 07 Jun 2008 11:38:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=Pmfm3orOXVdBCUDSj/Rfm9scOr/MSAe8elkOxVJtbC0=;
	b=lnCbt+9FY3WBoE0RDk9N8W9B8fAhlviq8iLeM2lyz1/w8l5fkz5PlWEE/OxlDRFxwT
	DkW/uir4ASa+d4JbCP2j2boy8P6jW3s2LtVI1euJO54xV2uiyW17cy7go1NZNgMi6IKQ
	p1eXr0r6WT+fCOt8/JppNckHqdqDYPjhLSNto=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=LuAvDRZtDaltWKPPapkk/nBBe6BBVDttRFeB430OEL51ORnTsaCruCeAASiPqVap88
	EZjhnEHGCzETZn8mWsz/mYY3OJj5sIZHBcDwWL8zgEXaCN4pYW9CylUcSUUwp5xiWOFP
	76fkWztcyKqe3Mj/3vIHrDRtRG2Q2qZiKxGNQ=
Received: by 10.110.15.9 with SMTP id 9mr337239tio.44.1212863883242;
	Sat, 07 Jun 2008 11:38:03 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 7 Jun 2008 11:38:03 -0700 (PDT)
Message-ID: <ca0f59980806071138s51f4ffb3hf1526c7f244c0311@mail.gmail.com>
Date: Sun, 8 Jun 2008 02:38:03 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Can we get video card information in EFI environment ?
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
X-List-Received-Date: Sat, 07 Jun 2008 18:38:09 -0000

Hi,

I encounter a small problem when writing the x86_64 EFI code. The
loader does work, but I'm struggle to get the frame buffer to work. In
order to do so, I need some information to fill in the linux header:

1. frame buffer address
2. frame buffer size
3. line buffer length

Other information, width, height and color depth can be retrieved
using UGA Draw protocol.

I have figured out the correct value for my macbook. By setting them
manually, I can get vesafb and efifb to work properly. intelfb is
supposed to work by accessing video card directly,  but it doesn't
work for me. imacfb is just a hack, it works if I feed in the value
properly.

But for a normal user, they can't know the values. Is there a way to
query them using pci interface, or is there some EFI service that I
miss ?

BTW, EFI 2.0 support Gop protocol which can be used to returned the
above information. Unfortunately, apple don't support it. When would
they upgrade to 2.0 ?

-- 
Bean


