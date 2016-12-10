Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cFlRN-0002hF-Sa
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2016 12:28:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cFlRL-0002fi-Mw
	for grub-devel@gnu.org; Sat, 10 Dec 2016 12:28:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cFlRI-0003fh-KK
	for grub-devel@gnu.org; Sat, 10 Dec 2016 12:28:03 -0500
Received: from mail-lf0-f52.google.com ([209.85.215.52]:33698)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cFlRI-0003fA-Dj
	for grub-devel@gnu.org; Sat, 10 Dec 2016 12:28:00 -0500
Received: by mail-lf0-f52.google.com with SMTP id c13so20008901lfg.0
	for <grub-devel@gnu.org>; Sat, 10 Dec 2016 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=mKHAvABc0rPDInT/lvpPd1bDsg2729xyFXQOZUYSHWA=;
	b=Zl+SknULn+gE9opOQwXgw1naVA+X2Fu/E17BIh8qf2p18Reiz+liHARa9G1ca3iHJF
	ofhCDzwyZMpU4rt6UOnzaWoQ9KiVDLfCh4IOwXV3c5aIgszhf1m7E8SOhI7O0Yt+05Lb
	h+xJJ3JvOfDYSIrZ90EL1/PqW2LpUknY3R7lVL10eAhyJEvt4G0TkhPbBII2Xj0PgjMa
	RGZ0b1AWUNZlImbrUba5xkQWKe1ZE5TAMa25dVdwo0y83FpJ4WJ4Oq0LW80f0VpvV35i
	7HaIhL1hgJEf7EtV4osxtJJPKFD1BB3q9fvpgKpJ873wHS+SYFMie4CNi/vhBmsU6iP8
	d/Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=mKHAvABc0rPDInT/lvpPd1bDsg2729xyFXQOZUYSHWA=;
	b=MaQLTdpT3EOA9qGYtzHSpD38p+jsJANFRRcsCu/XQTict9wPgEIWyelmJzKhvh7rM6
	BmnJzmtJTOQaXo5XaCl5nPb6TqEUklft8tduPQWyEgWo1djuphDE1olNaWLKQ2rjp104
	FrbL2nw0kpH56YZTQZ+kA22CzY2+Mtu54SPxinaD5tPNAeoNvU0GW4m67gB0GpGRES0R
	m4VZMIC+BTTOThpnBmrZm1H87UDbpmuugw1Vn8XhAko0ZVXd581YCp2M2GPxVhr7YJEE
	TshHyBpMgNdNswHQWPd2+UW2yXgKh9XadY4S6xzOpdOZRP4oCjtxXGbjgKSkC3wZl+Gc
	6gDw==
X-Gm-Message-State: AKaTC01OGLXnnGA9ZOaP+UKz95/TPO6iITvalzZqipojKev6dKSuOLl5Ve2flxhpfspi1w==
X-Received: by 10.25.40.212 with SMTP id o203mr28900310lfo.1.1481390818864;
	Sat, 10 Dec 2016 09:26:58 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	l141sm7452652lfl.0.2016.12.10.09.26.58 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 10 Dec 2016 09:26:58 -0800 (PST)
Subject: Re: edif / create files from a grub module
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <trinity-7abc752f-131c-4917-a665-834ba7258f49-1481058219089@3capp-mailcom-bs08>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <cfc4a409-00e1-c756-9b71-ac6a1265b94b@gmail.com>
Date: Sat, 10 Dec 2016 20:26:57 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <trinity-7abc752f-131c-4917-a665-834ba7258f49-1481058219089@3capp-mailcom-bs08>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Dec 2016 17:28:04 -0000

07.12.2016 00:03, Jean-Francois Le Breton пишет:
> Hello,
>      I would like to add some checks and modifications to the Linux command line 
> before booting the OS.
>      So I am considering writing a grub module which will modify some grub.cfg 
> parameters according to data retreived somewhere on dedicated hardware.
>       I just realized that it was not possible to write files (on EFI partition 
> or EXT4 partition).
>       Is there an available patch to allow file modifications ?
>       I am using grubx64.efi + my module.

There is no write support in GRUB nor am I aware of any plans to add
one. The only limited possibility is overwriting of existing file using
blocklists as long as it resides on plain device (no RAID/volume
manager/crypto/etc).



