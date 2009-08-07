Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZLbK-00045P-D8
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 05:19:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZLbH-00045F-C8
	for grub-devel@gnu.org; Fri, 07 Aug 2009 05:18:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZLbC-000451-Cj
	for grub-devel@gnu.org; Fri, 07 Aug 2009 05:18:58 -0400
Received: from [199.232.76.173] (port=56338 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZLbC-00044w-88
	for grub-devel@gnu.org; Fri, 07 Aug 2009 05:18:54 -0400
Received: from mail-pz0-f187.google.com ([209.85.222.187]:33755)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZLbB-0002ks-Ku
	for grub-devel@gnu.org; Fri, 07 Aug 2009 05:18:53 -0400
Received: by pzk17 with SMTP id 17so1554624pzk.1
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 02:18:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=AeSTQAWHSGe6u80ERlqAyIrpMZXlHyY330F9vw9qO6M=;
	b=RpVUMIE/Bl5htclUoqZ3KYYzVOHJpoFSfBPHK6Jek6SyZEMsLKYfx9Nc1pqLdeTA1n
	vb8nXhx/dPAAJ/OfcAB4Sj4x8P072PfqUTfJ42d9xgHtbl1eJcunIK9x+TM/8LA71tGv
	hqoftBIPSGjgwPkzHg0HeRxejRbSLgFGyae18=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UIOhCnEQni+97bOLWpJsRWjwcMWpTJZ4Ts9DkNzaTmXmnatmLTO/kSOmclQ9pKy6it
	flm0VWW6PXJJf0T3Wak6hq7+kNItMz3IrmobtJQumd0jF3/yf2EBFW8FX7hUBHxuHMCC
	lQrBXZR6zIMtfuJTX0ABm9yAmk6uvff7V/ikA=
MIME-Version: 1.0
Received: by 10.115.15.2 with SMTP id s2mr1325592wai.66.1249636731335; Fri, 07 
	Aug 2009 02:18:51 -0700 (PDT)
In-Reply-To: <1249635408.3592.7.camel@fz.local>
References: <5277f7fa0908070149p21d177f3r71672c7c5970afbb@mail.gmail.com>
	<1249635408.3592.7.camel@fz.local>
Date: Fri, 7 Aug 2009 14:48:51 +0530
Message-ID: <5277f7fa0908070218x778c3695p554785be501e8839@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Three question about grub2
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
X-List-Received-Date: Fri, 07 Aug 2009 09:19:00 -0000

On Fri, Aug 7, 2009 at 2:26 PM, Felix Zielcke<fzielcke@z-51.de> wrote:
> Am Freitag, den 07.08.2009, 14:19 +0530 schrieb J.Bakshi:
>> Hello list,
>>
>> I am collecting some toolkits in my usb-stick powered with grub2. I
>> installed grub2 in this stick from my debian squeeze box. During grub
>> configuration some question has developed in my mind and I might be
>> permitted to ask those in this list.
>>
>> 1] I am trying to boot the latest memtest86+ (v2.11) with grub2 as
>>
>> `````````````````````
>> menuentry "memtest86+-2.11"
>> {
>> set root=(hd0,2)
>> linux /memtest86+-2.11.bin
>> }
>> ```````````````````````````
>>
>> but grub reports
>>
>> ````````````````````
>> zImage doesn't suppoert 32-bit boot (try with linux16)
>> ```````````````````````
>>
>> I did some googling with this error but haven't found any solution.
>> What does it mean and how can I fix it ?
>
> grub tells you.
> Use linux16 /memtest86+-2.11.bin
>
>> 2] In syslinux.cfg we use "TEXT" to display message. How to do the
>> same in grub2 ?
>
> echo command.
>
>> 3] I have seen some distro has keyboard interactive feature in GRUB.
>> Like "press F2" for help etc. There should be a file with the required
>> messages to display. But how to bind it with F2 key within grub
>> configuration to make it work ?
>
> Official grub2 doestn't have such a feature.
> I don't know if Colin Bennet implemented this with his theme support or
> if the screenshots there just show how it could be displayed if there
> were such a feature.
>
>> I will be very grateful if someone kindly explain these. Also like to
>> know if any good doc is available.
>
> All avaible documentation is in the official wiki http://grub.enbug.org
>

Many many thanks. Now memtest86+ is booting without any problem.
Thanks for the other tips.
Wish you a nice time.


