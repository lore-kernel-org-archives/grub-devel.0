Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PWtd3-0005QR-SO
	for mharc-grub-devel@gnu.org; Sun, 26 Dec 2010 11:39:29 -0500
Received: from [140.186.70.92] (port=45450 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PWtd1-0005Me-W2
	for grub-devel@gnu.org; Sun, 26 Dec 2010 11:39:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nicolas.2p.debian@gmail.com>) id 1PWtd0-0005mG-Ph
	for grub-devel@gnu.org; Sun, 26 Dec 2010 11:39:27 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:60688)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nicolas.2p.debian@gmail.com>) id 1PWtd0-0005m2-Hr
	for grub-devel@gnu.org; Sun, 26 Dec 2010 11:39:26 -0500
Received: by wwb17 with SMTP id 17so8248753wwb.30
	for <grub-devel@gnu.org>; Sun, 26 Dec 2010 08:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=O4ZzHQRODRrl/kJp5sOnIi3SSum+NO1ffYjKkd7rae0=;
	b=uJ8oG3GmHiaUYuny91ADuxpEYAxR7TFwo4urTkFHUaHQ4dgy0MMbK2Yp+2IGwfz++O
	7g6Xe753U6Xl8lgRgWIArJfg2ZVzgn6PhXlKt9xI5Iy5TyfgoYT2Cbcg5QH8TAguVLvh
	UrAdxOdTSNcrM8384SzVtRvsCXxm1+3J8Pww4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=q35iXEhkqL/bFR+Uum+fxL9luIV683OCS7NjmVaT2ps8Gt3YqVN41VxwisT8mth358
	wu329G+q9H04Q+WyJY0o6C00CCf7VppN/WZZjWmvp6Myib2VHhb+uxBpttVgtVXhYdTH
	ipp8V1v2/2SWs1RwnJs4S751Rvqats6zUi8oI=
Received: by 10.227.168.79 with SMTP id t15mr6805038wby.200.1293381565662;
	Sun, 26 Dec 2010 08:39:25 -0800 (PST)
Received: from [192.168.1.13] (AReims-156-1-48-106.w86-192.abo.wanadoo.fr
	[86.192.223.106])
	by mx.google.com with ESMTPS id q18sm7761904wbe.5.2010.12.26.08.39.24
	(version=SSLv3 cipher=RC4-MD5); Sun, 26 Dec 2010 08:39:25 -0800 (PST)
Message-ID: <4D176FBB.4060103@gmail.com>
Date: Sun, 26 Dec 2010 17:39:23 +0100
From: =?UTF-8?B?Tmljb2xhcyBkZSBQZXNsb8O8YW4=?=
 <nicolas.2p.debian@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.15) Gecko/20101030 Icedove/3.0.10
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
References: <4D0FB8A2.5060407@gmail.com> <4D15E5C9.8000501@gmail.com>
	<4D164CC5.1090105@gmail.com> <4D16505E.3050209@gmail.com>
	<4D1670F1.7080701@gmail.com> <4D167D77.3000303@gmail.com>
	<4D171873.2060108@gmail.com> <4D171D34.80406@gmail.com>
	<4D172B19.3040509@gmail.com> <4D172F7D.1090909@gmail.com>
In-Reply-To: <4D172F7D.1090909@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB bulk transfert from GRUB ?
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
X-List-Received-Date: Sun, 26 Dec 2010 16:39:28 -0000

Le 26/12/2010 13:05, Vladimir 'φ-coder/phcoder' Serbinenko a écrit :

>> I think we can reasonably discover the particular switchable and
>> bootable device a grub-mkconfig time and put the single (vendor-id,
>> device-id, end-point-number, switch-string) in grub.cfg :
>>
>> usb_bulk_write --vendor 0x0af0 --device 0x7501 --endpoint 0 \
>>      --string
>> 0x55534243785634120100000080000601000000000000000000000000000000
>>
>> (example from /etc/usb_modeswitch.d/0af0:7501)
>>
> How exactly do we do it on mkconfig time? What prevents doing it on runtime?

Thinking about it for long, I don't really know which of mkconfig time or runtime is the best.

##### mkconfig time #####

I originally thought I would simply add the required switch command into some menuentry in grub.cfg, 
to switch the device, if the volume is located on a well known switchable device.

In prepare_grub_to_access_device() (in /usr/lib/grub/grub-mkconfig_lib), one can add some commands 
(or options to the search command), to switch the device, if the device that hold the boot volume is 
known to be switchable.

I also thought grub-probe might be enhanced (in probe() function) to query the vendor/product id of 
the underlying physical device and look for those vendor/product id in the usb_modeswitch database, 
then report "switchable" as an abstraction.

But, having a closer look at it, I now understand that this would require crossing all the levels 
down to the physical device, which might be a little tricky. (I don't know, may be it is something 
already done somewhere).

##### runtime #####

Nothing prevent selecting the right switch string and end-point at run time, based on the 
vendor/product id and the usb_modeswitch database. This is exactly what usb_modeswitch do. It might 
even be possible to share part of the code between usb_modeswitch and the GRUB counterpart, only 
changing the function calls from libusb to GRUB usb library. (Of course, the license for 
usb_modeswitch should be double checked before).

But we need to have a way to decide which device to switch and which not to switch, based on whether 
we need this particular device to boot. Again, switching a device early might lead to some problem 
later, in the operating system. For example, if we boot Windows from GRUB, having the Option device 
connected (and switched by GRUB), then Windows won't have access to the driver (which is located on 
the virtual CD), preventing the installation of this driver.

But here, we face a chicken and egg problem: In order to know a given device should be switched, we 
need to search the UUID (ou label or whatever) in this device.

##########

May be I walk the wrong way. It might be enough to add "usb_modeswitch" to GRUB_PRELOAD_MODULES in 
/etc/default/grub if one plan to boot from a switchable device, and let the "usb_modeswitch" module 
switch all known devices at runtime. This assume people able to build such a boot environment are 
not in trouble with installing the Windows driver by hand if they use Windows...

Or may be we can just add the switch feature in all menuentry except those clearly linked to Windows 
in 30_os-prober, assuming that switching early cannot cause trouble to any OS except Windows.

I don't know...

	Nicolas.

