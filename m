Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PO2ds-0005eB-DE
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 01:27:44 -0500
Received: from [140.186.70.92] (port=58715 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PO2dl-0005Xn-Ew
	for grub-devel@gnu.org; Thu, 02 Dec 2010 01:27:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PO2dD-00027S-2y
	for grub-devel@gnu.org; Thu, 02 Dec 2010 01:27:37 -0500
Received: from mail-qy0-f176.google.com ([209.85.216.176]:58095)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1PO2dC-00027L-WC
	for grub-devel@gnu.org; Thu, 02 Dec 2010 01:27:03 -0500
Received: by qyk10 with SMTP id 10so9526652qyk.0
	for <grub-devel@gnu.org>; Wed, 01 Dec 2010 22:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=q5xAhuXygZt4zriXwPwM98HLpCHMCQNbN8tizWClptE=;
	b=jrsINvQZwx3RpxMAY4p6ynSt952hoFEvPAFBmXSUJRkPQcvqQ9phB1S6TvCwQLNBiR
	vHj402ih6s1gtSnrPDeLtfieNC82VN9w4KnYI9grz3HwUKeEAbh5zt+Wk4sNmwTNE3mx
	IGAJRh1NZIkwz6K5SktQ90yQpie/AOcckbSj0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=bKYZEUjZeQKKCPYmAse3fOj1TIZ36HCGgymrg+BpuzzehCcedYELifWMsEBDcjHtjg
	PZ3Fjk0EY8Zl3NT6RpAIfKk76EV/El0J+FEcq5QVKj51r3DMQTf0JuLQLdPVEg8Dak+l
	Xi6ajTDxOlhIhFCfDf5BP8ZZL0JHPPBDMwcwY=
Received: by 10.229.191.75 with SMTP id dl11mr7943409qcb.248.1291271220172;
	Wed, 01 Dec 2010 22:27:00 -0800 (PST)
MIME-Version: 1.0
Received: by 10.220.159.144 with HTTP; Wed, 1 Dec 2010 22:26:39 -0800 (PST)
In-Reply-To: <AANLkTi=+h7Sw0rWPQUa8JLadqsYHwwtFohjAEToXWb62@mail.gmail.com>
References: <AANLkTinu8RKBNaifcfQGYRmACg7rtEi+d=6O6itcgvB1@mail.gmail.com>
	<20101201102429.GT21862@riva.ucam.org>
	<AANLkTi=+h7Sw0rWPQUa8JLadqsYHwwtFohjAEToXWb62@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Wed, 1 Dec 2010 22:26:39 -0800
Message-ID: <AANLkTikBFhqfEF=VvzxYAVy01CYe3mwKYkD4eEOzr5O5@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: increasing grubenv file size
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
X-List-Received-Date: Thu, 02 Dec 2010 06:27:41 -0000

On Wed, Dec 1, 2010 at 8:57 PM, Gnanasekar Loganathan
<l.gnanasekar@gmail.com> wrote:
> Hi Colin,
>
> We are storing environment variables like below:
>
> macaddr=ab:cd:ef:12:34:56
> bootfile=image.gnana
> ipaddr=172.30.16.203
> netmask=255.255.0.0
> serverip=172.30.16.90
> gatewayip=172.16.1.1
> ftpuser=username
> ftppasswd=password
> bootcmd=flash(0,0):XXXX-OS-8-3-9-23.bin;default_boot;boot

Are these environment variables being *set* from within grub itself,
or by an administrator booted into an OS? For persistent storage of
environment variables you can simply set the variables with the
grub.cfg, or in a separate cfg file which is sourced by the primary
grub.cfg (like /boot/grub/custom.cfg). Using a normal text file you
can include as many variables as you want, expanding as needed.

That's not to say that it will never be useful to have a larger
grubenv, but it doesn't sound like it's needed in your case.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

