Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8YYD-000809-SJ
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 07:13:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8YYC-0007z6-5T
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:13:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8YYA-0007yU-Ke
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:13:19 -0500
Received: from [199.232.76.173] (port=55051 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8YYA-0007yI-Db
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:13:18 -0500
Received: from ey-out-1920.google.com ([74.125.78.149]:33066)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <a.fettouhi@gmail.com>) id 1N8Y4X-0005Q2-2D
	for grub-devel@gnu.org; Thu, 12 Nov 2009 06:42:41 -0500
Received: by ey-out-1920.google.com with SMTP id 3so530549eyh.34
	for <grub-devel@gnu.org>; Thu, 12 Nov 2009 03:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=40ntHFwoXUlxxyDDusCfRKutBevqc5R5cufY4x8yN10=;
	b=U2qSyLvYSh0gDj5xC8m8chT+hsFWLWoX+BTmlMxZVLGzRTe/nd/u2Aule+hAFgpt2l
	bTKsOBMhT+adukF6+SADWW//xVO73naHdZqFYQYrHRhfdNdoeEg/Ia1f1EXY//z6tZFO
	6gSMy0Ew1Ps3WsddYUgWoQ3/O/Pstcx8O3tGg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=u+iDAVTVQvehhOIdixJsu3o2sOc+MYY3pP855hMZ2Qt8Bjng3GwaJHUVXaKEIeHgX7
	McuP8Fuw/CmxdT1REdSfmTY/9gev4UOMh63mQgaAuuTu1JJrmleUZZwHwL88SRUvDOr6
	Z8Wk+eIC/HgCuFXtsuRH9X5q3Cu2eJBf/ryZQ=
Received: by 10.213.26.199 with SMTP id f7mr7456700ebc.72.1258026160131;
	Thu, 12 Nov 2009 03:42:40 -0800 (PST)
Received: from ?192.168.1.3?
	(0x5da0ed46.cpe.ge-0-2-0-1101.svgnqu2.customer.tele.dk
	[93.160.237.70])
	by mx.google.com with ESMTPS id 28sm196174eyg.14.2009.11.12.03.42.37
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 12 Nov 2009 03:42:39 -0800 (PST)
Message-ID: <4AFBF433.9@gmail.com>
Date: Thu, 12 Nov 2009 12:40:35 +0100
From: "=?UTF-8?B?QW5kcsOpIEZldHRvdWhp?=" <a.fettouhi@gmail.com>
User-Agent: Thunderbird 2.0.0.23 (X11/20091001)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AFBE146.7090300@gmail.com>
	<3d64908c272936895f4a8250f3f65262@localhost>
In-Reply-To: <3d64908c272936895f4a8250f3f65262@localhost>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 (1.97.1) on RAID0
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
X-List-Received-Date: Thu, 12 Nov 2009 12:13:20 -0000

That sucks big time! <Sad>

info@dupondje.be skrev:
> To bad :)
> Its not possible to use dmraid with Grub2 yet.
>
> I had to switch bad to grub1 because its not possible to get it working.
> Hopefully some developper wants to implement this :)
>
> Sincerely,
> Jean-Louis
>
> On Thu, 12 Nov 2009 11:19:50 +0100, "André Fettouhi"
> <a.fettouhi@gmail.com>
> wrote:
>   
>> I'm using Arch Linux 64bit and I want to switch to grub2 since 2.0 is
>> getting somewhat close. I'm running a RAID0 (using dmraid) setup and I
>> can't figure out how to install grub2 on RAID0. With the legacy grub I
>> have to go into the grub command prompt and do the following
>>
>> # dmsetup mknodes
>> # grub --device-map=/dev/null
>> grub> device (hd0) /dev/mapper/raid_set
>> grub> geometry (hd0) C H S
>>
>> grub> root (hd0,0)
>> grub> setup (hd0)
>> grub> quit
>> # reboot
>>
>> how can I do this in grub2?
>>     
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>   

-- 
---------------------------------------------------------------
Dr. rer. nat. André Fettouhi, Postdoc.
Center for Phase Equilibria and Separation Processes (IVC-SEP)
DTU Chemical Engineering
Department of Chemical and Biochemical Engineering
Technical University of Denmark
Søltofts Plads
Building 229, room 218
2800 Kgs. Lyngby
Denmark
Telephone: +45-45252978
Fax: +45-45882258
E-Mail: af@kt.dtu.dk
---------------------------------------------------------------



