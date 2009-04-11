Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsdnr-00041X-Cq
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 10:03:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsdnp-00041R-78
	for grub-devel@gnu.org; Sat, 11 Apr 2009 10:03:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsdnj-00040I-Cy
	for grub-devel@gnu.org; Sat, 11 Apr 2009 10:03:24 -0400
Received: from [199.232.76.173] (port=55345 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsdni-0003zq-Jt
	for grub-devel@gnu.org; Sat, 11 Apr 2009 10:03:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:17592)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lsdnh-0008PL-DM
	for grub-devel@gnu.org; Sat, 11 Apr 2009 10:03:17 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1054449tia.10
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 07:03:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Z1bMVU9OBh99m3pTcCBXrU9jZQVqByyXO0Ivr4PYOCE=;
	b=L87yaZkVeygG/NqF5odSu2owRxyn4o5S7pcO76H7p0OPQRKSWcOv6w3QnZcVO7LvDm
	L45fXPZ4lQtYczDWDI/Gi9Ok4zuSG7SpweGdol4pNUYunXD1w5L71X37BkBWY+C8febN
	pqP8HZVWNS1/UZZGJ2jhUtZ3T81PvBhmqhVIo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bsOPb5t40ev3wY5rqAxZ/Ei20HWlx4bBSREInl9IE9M/R3ofnYLhkdh8LIF+8NhzcR
	dgsNB/T3CDN9ulo0gs2GyQBkENP1PrEviIIP9QwTep7fF/RJeri14FrGjU1gqjRKmwqi
	Un39iEQjcPavx/1xtfWpi57fWENKScfDrQxmw=
MIME-Version: 1.0
Received: by 10.110.28.15 with SMTP id b15mr4376738tib.9.1239458595110; Sat, 
	11 Apr 2009 07:03:15 -0700 (PDT)
In-Reply-To: <200904111850.14993.okuji@enbug.org>
References: <ca0f59980903301041w3348c1bfw28403535258a4116@mail.gmail.com>
	<ca0f59980904092217p19f8ba4by2cc681f2e2971bc4@mail.gmail.com>
	<ca0f59980904101317u1d7e8775kb325610d72b92e4c@mail.gmail.com>
	<200904111850.14993.okuji@enbug.org>
Date: Sat, 11 Apr 2009 22:03:15 +0800
Message-ID: <ca0f59980904110703w7adb7deci64ff08cc89697fea@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of normal mode (version 2)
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
X-List-Received-Date: Sat, 11 Apr 2009 14:03:25 -0000

On Sat, Apr 11, 2009 at 5:50 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Saturday 11 April 2009 05:17:43 Bean wrote:
>> Hi,
>>
>> Another update for the patch:
>>
>> sync with svn r2074
>> misc bug fixes
>> change build script for i386-efi, i386-coreboot, i386-ieee1275 and
>> x86_64-efi as well as i386-pc, grub-emu now builds properly for
>> i386-pc.
>> support the use of #! in the script file. It would switch to the
>> selected parser, read the file, then restore to the original parser
>> before returning.
>> configfile/source now back to previous syntax, as there is no need to
>> change parser in here anymore.
>
> I am afraid that this patch is getting too big to review. Honestly, I would
> like you to check in some parts quickly, and the rest still requires more
> discussion. Anyway, I think it is a good practice to check in one thing at
> one time, so splitting the patch is a good thing. For example:
>
> - handler unification -> one patch
> - config embedding -> one patch
> - parser separation -> one patch
> - viewer separation -> one patch
> - misc module -> one patch
> - etc.
>
> Due to the volume, I am not certain if I have really read everything. :(

Hi,

All right.

-- 
Bean


