Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEMwb-0002EH-A6
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 09:34:49 -0400
Received: from [140.186.70.92] (port=45359 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEMwW-00028A-UL
	for grub-devel@gnu.org; Tue, 18 May 2010 09:34:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <frombenny@gmail.com>) id 1OEMwF-0007N5-As
	for grub-devel@gnu.org; Tue, 18 May 2010 09:34:29 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:58930)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <frombenny@gmail.com>) id 1OEMwF-0007Mf-5V
	for grub-devel@gnu.org; Tue, 18 May 2010 09:34:27 -0400
Received: by wwa36 with SMTP id 36so3205762wwa.0
	for <grub-devel@gnu.org>; Tue, 18 May 2010 06:34:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=AEnyoLvVizJXOngZCl0IRXrPLrd0fogE/ddPzp0JovM=;
	b=YpY6nsyjdcD8GfzVtI7H+Q/4pMf95d77NHNLxWITat3zGGzKQ6LkKnaafpBv6NQSB1
	1wm0GBlWBKDD1uoDsNuKkf9HJj4EHFkwU764puh7oFjSATvblhJIJadBE0xFwQniiqPP
	fuKNk6gKFkKJVAi2UGfDDeLMS2S2LMaFE3AN0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Xr67cLQbHQ0cgmaAOXBoM75odWlpOZXqqz05pb7Y4yqWcXpltyXOr0ux3upSQ374Jv
	wQon1rrh5iLjQPQAwcNc/6TLd3qiX9GdE3+rTyQT6zTWVo63FFmThJtu095yhSLafpcv
	fOkzy+5sv3TufYnQgskY9MbRwSAQ0I8EC+QKk=
Received: by 10.227.127.132 with SMTP id g4mr6312223wbs.177.1274189665470;
	Tue, 18 May 2010 06:34:25 -0700 (PDT)
Received: from [192.168.1.2] (cho49-1-89-90-10-184.dsl.club-internet.fr
	[89.90.10.184])
	by mx.google.com with ESMTPS id e82sm2386801wej.16.2010.05.18.06.34.24
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 18 May 2010 06:34:25 -0700 (PDT)
Message-ID: <4BF29760.4020206@gmail.com>
Date: Tue, 18 May 2010 15:34:24 +0200
From: Frombenny <frombenny@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; fr-FR;
	rv:1.9.1.9) Gecko/20100423 Thunderbird/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <mailman.0.1274102495.27675.grub-devel@gnu.org>
	<4BF23DD1.6090604@pricom.com.au>
In-Reply-To: <4BF23DD1.6090604@pricom.com.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 facility to boot ISOs?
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
X-List-Received-Date: Tue, 18 May 2010 13:34:46 -0000

Here's an example to launch an iso of gpartedlivecd from Grub2. I always 
add it on my 40_custom file :

menuentry "ISO Live - GParted Live" {
insmod loopback
insmod iso9660
set isofile="/iso/gparted-live-0.5.2-1.iso"
loopback loop (hd0,5)$isofile
set gfxpayload=800x600x16, 800x600
linux (loop)/live/vmlinuz locale=fr_FR keyb=fr console-setup/layoutcode=fr gl_kbd=fr gl_lang=fr_FR gl_numlk=off gl_batch boot=live union=aufs noswap noprompt ip=frommedia toram=filesystem.squashfs findiso=$isofile
initrd (loop)/live/initrd.img
}

There are others examples on this page : 
http://doc.ubuntu-fr.org/tutoriel/grub2_lancer_des_images_iso

You can use the soft here : http://liveusb.info/ to launch one or more 
iso(s) from an USB key.

In short, Grub2 have made a great job yet.. Now to spread it, it depends 
on linux distributions to implement it in their isos.

Benoit

Le 18/05/2010 09:12, Philip Rhoades a écrit :
> People,
>
> I started this thread quite a while ago (I have asked LQ why it has 
> another user's name on it):
>
> http://www.linuxquestions.org/questions/linux-software-2/booting-of-raw-iso-from-grub-lilo-though-preferably-grub-367901/ 
>
>
> but haven't ever gotten a workable response.  I realise that ISOs from 
> different distros are set up differently but is it a 
> feasible/desirable feature to think about for GRUB2?
>
> Thanks,
>
> Phil.

