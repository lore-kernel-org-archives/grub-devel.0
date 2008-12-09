Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAAsn-0005PV-2X
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2008 17:16:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAAsk-0005PH-Oc
	for grub-devel@gnu.org; Tue, 09 Dec 2008 17:16:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAAsi-0005P5-Dy
	for grub-devel@gnu.org; Tue, 09 Dec 2008 17:16:41 -0500
Received: from [199.232.76.173] (port=49890 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAAsi-0005P2-Ab
	for grub-devel@gnu.org; Tue, 09 Dec 2008 17:16:40 -0500
Received: from rv-out-0708.google.com ([209.85.198.240]:62230)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LAAsi-0006Mx-2e
	for grub-devel@gnu.org; Tue, 09 Dec 2008 17:16:40 -0500
Received: by rv-out-0708.google.com with SMTP id k29so159983rvb.6
	for <grub-devel@gnu.org>; Tue, 09 Dec 2008 14:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition:x-google-sender-auth;
	bh=aqdCvjgDd/LQJQWu+0pMTnlkKBsloOc4aMvYSjhNrQg=;
	b=DgZUrxyG82D8hPohNWRDEmwsxKctvnAsnCiV/xdq90FbBOLdAKWyBC+k3Rh8af+Mvd
	MDns1wPFTNAem0SOXbul76o+Fm6V0xKeekLCU3x0fsxwwUznR45gPkmOANmR4kG4zdfX
	bbXNUXLWoQvPzNfDTZOhoi6AxZUdFXBbMJWzg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition:x-google-sender-auth;
	b=J0M0wvPshN+UYDN3LLrPw/B8PWNkpBmN0mkMB5AsQnGENE1SAhnPTjS98CHTmADphk
	p3HNC2OpmxMngsRlpOTSQIxkLN80UYD1SU/z3vMAQqA+qtXZQVV55oDX0njoQ8nh4S+e
	2vHwYRo+snvZxBTv72Ly4nOSS+csz4ZOWnvig=
Received: by 10.141.67.21 with SMTP id u21mr289055rvk.123.1228860995889;
	Tue, 09 Dec 2008 14:16:35 -0800 (PST)
Received: by 10.141.97.10 with HTTP; Tue, 9 Dec 2008 14:16:35 -0800 (PST)
Message-ID: <a5d587fb0812091416rfd70084nadc63c308d65db3e@mail.gmail.com>
Date: Tue, 9 Dec 2008 23:16:35 +0100
From: "Michal Suchanek" <hramrach@centrum.cz>
Sender: hramrach@gmail.com
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Google-Sender-Auth: 4ddba3fc41c38d02
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB2 on efi32 - Apple Mac Mini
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
X-List-Received-Date: Tue, 09 Dec 2008 22:16:43 -0000

Hello

I tried installing GRUB2 on a Mac mini.

There are issues on this platform, and it seems they are too
fundamental to resolve over IRC.

I have installed

OS X 10.4

reFit (some older version which I installed some time ago to make the
system reasonably multibotable).

I could not get the PC version of grub (Debian testing package) to
work with reFit + Apple BIOS emulation - Linux failed to boot as
legacy system. Previously I was using the NetBSD loader which worked
fine.

I installed the efi32 grub version (followed the TestingOnMacBook page
of the wiki, built the grub on a LiveCD and copied the files to the OS
X over network).

Now I can
 -- bless grub with the OS X bless command
  this makes GRUB the default (only) boot loader until OS X next
starts, when OS X boots it makes reFit the default (only) loader again
 -- load GRUB from reFit
  this starts GRUB but the menu is not loaded.
  I can load it with
     configfile /efi/grub/grub.cfg
  or
    chainloader /efi/grub/grub.efi

 Loading reFit from GRUB works about every other time but loading
grub, OS X, or the efi32 GRUB from Debian works always. The Debian efi
GRUB is not seen by reFIT, it probably does not understand ext2.
Interestingly, it also does not see the copy of GRUB in my home on OS
X which should be complete, including a config file.

 Booting legacy systems no longer works - a message that no system
disk is available is always displayed, only with a PC CD inserted the
CD is booted regardless of the legacy media specified in GRUB or reFit

I also did not find any option for rotating the GRUB output to match
the way the display is mounted. As I understand it GRUB uses the
'console' menu by default which is very simple but as there is no PC
bios at this point it still has to draw the characters, right?

Thanks

Michal


