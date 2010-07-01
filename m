Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUP8q-00028I-8m
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2010 15:09:44 -0400
Received: from [140.186.70.92] (port=54013 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUP8j-000256-Ba
	for grub-devel@gnu.org; Thu, 01 Jul 2010 15:09:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <groknok@gmail.com>) id 1OUP8e-0005e3-0u
	for grub-devel@gnu.org; Thu, 01 Jul 2010 15:09:37 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:65181)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <groknok@gmail.com>) id 1OUP8d-0005du-MQ
	for grub-devel@gnu.org; Thu, 01 Jul 2010 15:09:31 -0400
Received: by gyf1 with SMTP id 1so1716696gyf.0
	for <grub-devel@gnu.org>; Thu, 01 Jul 2010 12:09:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=XtluI4d8NOTVcIdDMSmfH1XgH/rD9Q12DxCrFXD5Syk=;
	b=dbfbxf1oNQ6mFDGso7jr10iRfkMLKKQsd2xYITNowjGZL0Br4WRmvBqBKcva1+Lop/
	FtcFg1JqJdoe24B1Gfo0Oj9RUfXSBUS4wEpZtMXjrIeao8QlnvshNZy01zpZ9R99Y8hC
	xDHN8YyIufDwSPKlqxBrFWc0B9CMD2quOgiDA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OU5jLtyx5QKJ6JG6nyW8hJbkdyrsfXsHBWqi71BvQdZkF4Zp1MI67/TocN+lz4Hh2v
	sHiaNueNfe6fPUvDR9Z3FUoTvS6K05r7zDBezR4vECK2g2X/K+DhyvZSveH8abZBiEtE
	CtFgnRzUNyETsVwLABlvU4Zivr8+hsBszffQU=
MIME-Version: 1.0
Received: by 10.229.233.85 with SMTP id jx21mr6544122qcb.225.1278011363407; 
	Thu, 01 Jul 2010 12:09:23 -0700 (PDT)
Received: by 10.229.25.203 with HTTP; Thu, 1 Jul 2010 12:09:23 -0700 (PDT)
In-Reply-To: <29469ec35f179518469146be812f293b@mail.hyarros.com>
References: <3939aba7614d81ab0dbb3b1cd5d35caa@mail.hyarros.com>
	<20100630094029.GN21862@riva.ucam.org>
	<ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
	<alpine.DEB.2.00.1007010805550.3242@birdy>
	<812455549bed0694b404058d9ebde40a@mail.hyarros.com>
	<29469ec35f179518469146be812f293b@mail.hyarros.com>
Date: Thu, 1 Jul 2010 20:09:23 +0100
Message-ID: <AANLkTimOp_aUgQ4GvHELUAqzr9BD0zFpggwLfvOZKdh3@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: UEFI Boot with Grub-Experimental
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
X-List-Received-Date: Thu, 01 Jul 2010 19:09:43 -0000

On 1 July 2010 18:54,  <stephen@hyarros.com> wrote:
> Something I forgot to mention that's important -- (sorry for the spam)
> -- GRUB tries to initalize with 800x600 regardless of what $gfxmode is
> set to.
>
> set gfxmode=1024x768
>
> will still result in GRUB trying to initalize the video as 800x600
> after the 'boot' command is issued.
>
> -stephen

This thread probably fits better in the grub help forum, nevertheless
I will share some of my experience in case it helps.

A few weeks ago I managed to add graphical boot to my PC. It took me a
few hours to figure out how to do it because of lack of documentation.
So I had to read a bunch of shell scripts, as well as some C code, and
see how they string together. I found one page of useful information,
though it is partly out of date:
http://grub.enbug.org/gfxterm

The gist of the story is that to enable graphical boot, which is what
you appear to be trying to do as you are using "set gfxmode", you need
to have fonts available for grub. Moreover they must be in Unicode.
That is where the link I provided above was useful to me, it showed
how to create the fonts.

As I have Windows on my PC, I grabbed one of the Microsoft fonts,
arialuni.ttf, and converted it to pf2. Alternatively you can try to
create it yourself from GNU unifont, and still a third possibility, if
you have Ubuntu installed, is to use unicode.pf2 that is installed in
/boot/grub.

Whichever way you obtain the fonts file, you need to make it
accessible to grub, and let it know where you put it. In my case I
created an "extra" directory off /boot/grub where I put the fonts file
as well as the background image.

The next step is to edit the grub default file. I use the default
upstream location, so the file would be:
 /usr/local/etc/default/grub

Note that if you built and installed grub from upstream sources that
file is not installed automatically, you have to create it and then
add contents to it. I am pasting below the contents of my file,
expunged of comments. Note the last line where I tell grub where to
find the fonts:

GRUB_DEFAULT=0
GRUB_TIMEOUT=4
GRUB_CMDLINE_LINUX_DEFAULT="quiet rhgb"
GRUB_CMDLINE_LINUX="rootfstype=ext4"

GRUB_TERMINAL_OUTPUT=gfxterm
GRUB_GFXMODE=1280x1024x32
GRUB_GFXPAYLOAD_LINUX=1280x1024x32
GRUB_FONT=/boot/grub/extra/arialuni.pf2

I also have a nice background image that I got from Gnome Art. I could
say how I made it work with grub but it is outside the scope of your
question.

