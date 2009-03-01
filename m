Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ldncl-0002Ar-OC
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 10:30:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ldncj-0002AU-P7
	for grub-devel@gnu.org; Sun, 01 Mar 2009 10:30:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ldncg-0002A0-CA
	for grub-devel@gnu.org; Sun, 01 Mar 2009 10:30:36 -0500
Received: from [199.232.76.173] (port=58052 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ldncg-00029x-3s
	for grub-devel@gnu.org; Sun, 01 Mar 2009 10:30:34 -0500
Received: from mail-fx0-f172.google.com ([209.85.220.172]:56192)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Ldncf-0003t9-Li
	for grub-devel@gnu.org; Sun, 01 Mar 2009 10:30:33 -0500
Received: by fxm20 with SMTP id 20so1679861fxm.42
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 07:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=fuB6HFE/Xo3U7KUfvru0WErZFNqEp8Gzw1Fs9YfKtWw=;
	b=HtYLmDJ7yzBtQOLZTm4V+3JbpN1u7sOxqi7A4mysvAjTqlZWxu3PzWNaJVTqZqfaIw
	43ciag46QDx+h5XPoyp6r114pB1chQzZkWnrxM3szS7D/ULqqu+Qm+tdNzfyffRYvEYL
	8fnq1uhAwExJyrDA//1N+jBdRFobilMKQLQYQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=e12boFrd/FMhfN/OiPQQlfvXoVrJ3I8Vl/tqyvZD7rX8hLC2O3+Jo7Kbbb8nXem/YN
	fej5fMt7ZfUN1MbDwXVnC1y3jSfCBGu6yq5U8J/fqdEgp4Th0B/hEGJkY6GGYI6YJqIA
	Z8xmTOG29Vmj/Le2BHjHIKX43zAJ7p6+ZcDL4=
Received: by 10.86.95.8 with SMTP id s8mr5745366fgb.28.1235921432752;
	Sun, 01 Mar 2009 07:30:32 -0800 (PST)
Received: from ?192.168.1.25? (83-134.203-62.cust.bluewin.ch [62.203.134.83])
	by mx.google.com with ESMTPS id d4sm9921667fga.45.2009.03.01.07.30.32
	(version=SSLv3 cipher=RC4-MD5); Sun, 01 Mar 2009 07:30:32 -0800 (PST)
Message-ID: <49AAAA17.8010404@gmail.com>
Date: Sun, 01 Mar 2009 16:30:31 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49A50DA2.20604@netsyncro.com> <49A532A3.1090007@gmail.com>
	<b741c2440903010655q34002378meeed79e5ffdf80e1@mail.gmail.com>
In-Reply-To: <b741c2440903010655q34002378meeed79e5ffdf80e1@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Interesting GSoC project ideas for 09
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
X-List-Received-Date: Sun, 01 Mar 2009 15:30:38 -0000

liu Aleaxander wrote:
> can Implementing a chinese supported  grub be a grub-soc idea?
> thanks.
No. Because it's already done
> 
> On Wed, Feb 25, 2009 at 7:59 PM, phcoder <phcoder@gmail.com> wrote:
> 
>> Some other ideas:
>> HID:
>> -bluetooth keyboard
>> -mouse support
>> More graphics drivers
>> FS:
>> -btrfs
>> -Hammer (dragonflybsd)
>> Network
>> -TFTP
>> -TCP/IP
>> --NFS
>> --SMB
>> --AFP
>> --FTP
>> --HTTP (last two would allow plain grub2 used to install linux distribution
>> by just pointing at right internet server)
>> -TFTP
>> Firewire
>> Scripts:
>> -Finish scripting engine, loops, functions, pipes,...
>> -Runtime autoconfig which scans all the drives and creates a list of
>> detected OS. Very useful for demonstrations and recovery
>> Realmode hooks including map and memdisk
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> ------------------------------------------------------------------------
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


