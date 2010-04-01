Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxNkK-00022C-2n
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 12:59:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxNkH-00021D-A5
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:59:53 -0400
Received: from [140.186.70.92] (port=43637 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxNjy-0001ux-O4
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:59:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <frombenny@gmail.com>) id 1NxNjq-0006KJ-OW
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:59:28 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:50000)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <frombenny@gmail.com>) id 1NxNjq-0006JT-Jc
	for grub-devel@gnu.org; Thu, 01 Apr 2010 12:59:26 -0400
Received: by bwz19 with SMTP id 19so85135bwz.26
	for <grub-devel@gnu.org>; Thu, 01 Apr 2010 09:59:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=D3VZzJ6b2qTVGwTE2lCcIfljGl71GddtLGyOqO4zgWY=;
	b=hwWzB0JXeGb66Md5+fPChgvChYfsHTqhg4UKlpXiEM0A1Rvlev3aZN5+jWmKY/Vp1m
	AHKZehSLFm/1K1Cq/kVT5FpX3XKUOW4wih+LWr60nrZs+zDP+qiQ/bChNxWQe26Uae4a
	R0sJH+uCw2IYSyZ8SRJBrgZ9qvHiC+HKySVc8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=rwWXNQbd56AXRJmT321w79smD+7djKq2GgZYjQDaDJedrtpedwWHPOB/uUnTf0CtCO
	toqdTO10c+E7wsQU+j70V4XpaeosTHgIE9vIpUMS5lmd09pm8fc/jNxueadqMVyqfNdu
	aqud1UlJGsLTwxtvqM3bAt4oV/mYGs0Q+rsRA=
Received: by 10.204.138.212 with SMTP id b20mr1736514bku.63.1270141152159;
	Thu, 01 Apr 2010 09:59:12 -0700 (PDT)
Received: from [192.168.1.2] (cho49-1-89-90-10-184.dsl.club-internet.fr
	[89.90.10.184])
	by mx.google.com with ESMTPS id l1sm68618370bkl.8.2010.04.01.09.59.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 01 Apr 2010 09:59:11 -0700 (PDT)
Message-ID: <4BB4D0DD.3070106@gmail.com>
Date: Thu, 01 Apr 2010 18:59:09 +0200
From: Frombenny <frombenny@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; fr-FR;
	rv:1.9.1.8) Gecko/20100322 Thunderbird/3.0.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <105811540531718@192.168.2.69>
In-Reply-To: <105811540531718@192.168.2.69>
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Apr 2010 16:59:53 -0000

Your question is how to make a cd with grub on it ? Or a way to boot an 
iso from grub ?

If it's the second question, I made this page for the ubuntu doc in 
French : 
http://doc.ubuntu-fr.org/tutoriel/grub2_lancer_des_images_iso#versions_karmic

With an entry for Ubuntu (for an iso located in an iso folder on 
/dev/sda5) like that :

menuentry "ISO Live - Ubuntu 9.10 Karmic AMD64" {
insmod loopback
insmod iso9660
set isofile="/iso/lucid-desktop-amd64.iso"
loopback loop (hd0,5)$isofile
linux (loop)/casper/vmlinuz locale=de_DE bootkbd=de console-setup/layoutcode=de iso-scan/filename=$isofile boot=casper file=/cdrom/preseed/ubuntu.seed noprompt quiet splash --
initrd (loop)/casper/initrd.lz
}

Just change the line "set isofile=" to your version of ubuntu iso.


Benoit

Le 01/04/2010 15:49, Thomas Schmitt a écrit :
> Hi,
>
> i would like to learn how GNU xorriso can make
> use of GRUB.
>
> Are there any specs available, or an example
> of a GRUB enhanced ISO 9660 image that boots
> from CD on PC BIOSes ?
>
> I know about ECMA-119 (ISO 9660) and El Torito
> CD booting specs, but few about GRUB.
>
>
> In january 2010 Robert Millan announced
> GNU isofsmk. In the course of the following
> discussions he wrote:
>    
>> So if you'd like to create a GRUB bootable disk, you'd do something
>> like:
>>    cat boot.img core.img>  tmp
>>    mkisofs --embedded-boot tmp -o grub.iso -r somedir
>>      
> I did this with isofsmk-1.13 and a dummy file
> "tmp" (not boot.img+core.img) in the hope to
> learn what kind of El Torito record gets
> produced. But i cannot spot any.
> mkisofs just copied "tmp" to the System Area in
> block 0 to 15 of the ISO image.
>
>
> So i would need a more realistic test setup
> or some explanations.
> Any help with a quick start is appreciated.
>
>
> Have a nice day :)
>
> Thomas
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>    


