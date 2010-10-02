Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1yIO-00016r-JW
	for mharc-grub-devel@gnu.org; Sat, 02 Oct 2010 05:22:20 -0400
Received: from [140.186.70.92] (port=44294 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1yII-0000zP-UW
	for grub-devel@gnu.org; Sat, 02 Oct 2010 05:22:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1yE0-0007Sn-Kw
	for grub-devel@gnu.org; Sat, 02 Oct 2010 05:17:49 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:57919)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1yE0-0007Sg-Fy
	for grub-devel@gnu.org; Sat, 02 Oct 2010 05:17:48 -0400
Received: by iwn33 with SMTP id 33so7393037iwn.0
	for <grub-devel@gnu.org>; Sat, 02 Oct 2010 02:17:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=c05yFGStgGsNvVzaO3uzgSXeMwBtcAbzIaL0opZ6BkM=;
	b=AKzrxDMGX7TXbHtgRKYNNXt/AX6JR5Cd3UGP6UoXPshYkNRjh2q6YksczHUHLL8fvV
	TXF8iLHX5nNdY6w3h85mxHLj1eWDTeGxOtaR/zFVGVFm4WCX7MwD1FTdQ7ChUuHQARig
	uzNaort3qt71hXri+VwWXzWue/z5wQNAdObwQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Cwjmze4g7F6RvnLQuwpu4lFKsiSeyVPNa/xo+XneiMIsxZW5ye4dk7b0/zwNDu2jAy
	6NgWu8tlZYcCT4KfufPI8E3FmizNWeO5ReL5yDM1bclZ01s2pfZpqwFp2L2b0lxZeGu8
	JfEV3gBHyS5HSb+bOxzNtXbGcjOmPLjUq4PZg=
MIME-Version: 1.0
Received: by 10.231.11.130 with SMTP id t2mr6940186ibt.154.1286011067724; Sat,
	02 Oct 2010 02:17:47 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Sat, 2 Oct 2010 02:17:47 -0700 (PDT)
In-Reply-To: <4CA64153.2050103@gmail.com>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
	<4CA5D0A0.70107@gmail.com>
	<AANLkTimhKexVM3fMoOOgPEXz1ZZsxJFhG_BE5svUEiJ5@mail.gmail.com>
	<4CA61001.20803@earthlink.net>
	<AANLkTiku+5o2WQA696CrV_p=Ocp4x2YdHofGgg14WV84@mail.gmail.com>
	<4CA64153.2050103@gmail.com>
Date: Sat, 2 Oct 2010 10:17:47 +0100
Message-ID: <AANLkTinrq1GSG4rzkqdgidhr9dXQ=ORnmyjqubc+jDdn@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 02 Oct 2010 09:22:17 -0000

2010/10/1 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> On 10/01/2010 08:55 PM, Piscium wrote:

>> The conclusion appears to be that the jpeg module in grub2 is very
>> fussy about the files that it displays. Note there was nothing special
>> about the files I wanted to display. The "green_mountains" was taken
>> from a blog, and the two 1280x1024 images were taken from the Gnome
>> Art website.
>>

> It's not really "nothing particular". With pictures taken by my camera
> it works fine.

The site I mentioned, Gnome Art is this:
http://art.gnome.org/backgrounds

It is where some people come to get nice background images, and not
just Gnome users. For example, in my Windows PC at work I have a
background from this site. So it would be good if pictures from this
site could be displayed with grub2. They are just normal pictures.

In fact I think the site could be used as a test resource for the
grub2 background image feature, as it has images created by various
people in various sizes and with various cameras and software
packages.


>> There is a file grub-core/video/readers/jpeg.c. It has plenty of debug
>> statements like:
>> =A0 =A0 "grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: huffman decode fails=
");
>>
>> Is there some easy way to read the text of these messages? (I have no
>> JTAG and my hardware does not support virtualization).
>>
>>
> They aren't debug messages but error messages which are shown if you
> call background_image manually.

By loading the image files manually on the command line I got this
error message for both problem files:
"jpeg: invalid 0xFF in data stream"

This comes from jpeg.c, line 124.

I have created a bug report as you requested, unfortunately I could
not attach the said files as they exceed the site limit. If you want I
can email the files to you or upload to some temporary place of your
choice. (The file sizes are 2.1 Mb and 577 Kb).

