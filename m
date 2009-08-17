Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md7nD-0001Ax-TG
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 15:22:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md7nC-0001Aq-MK
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:22:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md7n7-00019c-9B
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:22:53 -0400
Received: from [199.232.76.173] (port=42848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md7n7-00019Z-3a
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:22:49 -0400
Received: from mail-ew0-f207.google.com ([209.85.219.207]:41049)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <xiphmont@gmail.com>) id 1Md7n6-0006FV-P5
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:22:48 -0400
Received: by ewy3 with SMTP id 3so1128252ewy.42
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 12:22:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1DBDK5M0EtT/H0BWwaV+nOejIJ612YnUUTEaeyUC+wA=;
	b=qcPLvStZBgHeEHmkvsSQA2uFihu7pQN5pzQccFhrKJbPc5LkwtrcMe8FvwEY2Dv5va
	qHWmoU9ps89RbIRODW3kADwmyynO5Ql8iXN8jCg+uvAb8fGdVhAsUd57WNFgLyxv1uNw
	hUxvBmwI6hrXL36WzgjeDVp8VmMreiVZzgrEQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UqZQWUjnBVDLcVRT+FQhMqJZzE+Lqhb+s/5oZKZvxzu/PsN/B1pJ+UKEmDALG/NwUs
	GYfHUDH4kK81AW3rwZOIzTs0mwsWaKJT5IQ2l2ZtYE8P+vA3sw1cFcZj9rFOq1xgBy6n
	eOg4v6Tre4CsQpeQ4Ty1mdNTqoAusO5r6zvSg=
MIME-Version: 1.0
Received: by 10.210.137.18 with SMTP id k18mr3653524ebd.47.1250536967918; Mon, 
	17 Aug 2009 12:22:47 -0700 (PDT)
In-Reply-To: <d7ead6de0908170309ra07e144x2a9e4fdf51c1e65b@mail.gmail.com>
References: <806dafc20908161802y58934067jf2ebdffa753af403@mail.gmail.com>
	<d7ead6de0908170309ra07e144x2a9e4fdf51c1e65b@mail.gmail.com>
Date: Mon, 17 Aug 2009 15:22:47 -0400
Message-ID: <806dafc20908171222l1e150442r199689c85dace971@mail.gmail.com>
From: Monty Montgomery <xiphmont@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Mon, 17 Aug 2009 19:22:54 -0000

On Mon, Aug 17, 2009 at 6:09 AM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Mon, Aug 17, 2009 at 3:02 AM, Monty Montgomery<xiphmont@gmail.com> wrote:
>> After applying the patch, "grub-probe -v -t fs /" and "grub-install
>> /dev/sda" both succeed without incident on the 6TB XFS volume.
>> However, upon reboot:
>>
>> GRUB loading.
>> Welcome to GRUB!
>>
>> Entering rescue mode....
>> error: out of disk
>> grub rescue>
>>
> Looks like biosdisk is unable to access post-2TiB. Can you try with
> ata.mod? (by adding --disk-module=ata to grub-install line)

No go.  This reports:

GRUB loading.
Welcome to GRUB!

Entering rescue mode....
error: no such disk
grub rescue>

(this is a medium sized hardware RAID 6 configured to use LBA64)

Monty


