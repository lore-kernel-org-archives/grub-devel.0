Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JydyO-0007Fa-0E
	for mharc-grub-devel@gnu.org; Tue, 20 May 2008 22:22:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JydyM-0007DB-3N
	for grub-devel@gnu.org; Tue, 20 May 2008 22:22:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JydyI-0007A0-MT
	for grub-devel@gnu.org; Tue, 20 May 2008 22:22:33 -0400
Received: from [199.232.76.173] (port=40949 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JydyI-00079v-F1
	for grub-devel@gnu.org; Tue, 20 May 2008 22:22:30 -0400
Received: from wa-out-1112.google.com ([209.85.146.183]:23994)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1JydyI-0003u7-0W
	for grub-devel@gnu.org; Tue, 20 May 2008 22:22:30 -0400
Received: by wa-out-1112.google.com with SMTP id m34so3550637wag.10
	for <grub-devel@gnu.org>; Tue, 20 May 2008 19:22:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=8XgUie0MmXDdQhOabyjepBGqt6Dfoyco0wbxDbWDTzM=;
	b=ipYiGZ1AY3mMMKPle4objf9QWS95nnIDw5dB9bAOlBcM9ZLjJFcYFRLrstc9lpsA9ZfmmxZmnCYDuRy4fXpi+wNWYEwtMnChoCKyZaNhy7DUTiBo92Etqf3sCM691BrvoSmFDvNhsnpFLzaQSKAx/KSXSDHcYqOCQceZHKMgM6c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=yCaASk6CV++Nsbqss6uZvL7TL1XIpI7HA1iHVczh/QvaIwQmn1XGgLj8IbsXTshgVFQGBGetmRK0CHL8L0gqDIp7rDyVCblJF36wVlUogoukzm43g5ZTYRPsUCvEhk1q3jabmbFUz2tGJBR5YLIj+X0xayzqzGqbrkcFHM2J2Ew=
Received: by 10.114.77.1 with SMTP id z1mr9638497waa.123.1211336545923;
	Tue, 20 May 2008 19:22:25 -0700 (PDT)
Received: by 10.114.202.9 with HTTP; Tue, 20 May 2008 19:22:25 -0700 (PDT)
Message-ID: <b6a2187b0805201922i465879e1v4049feb255f7644@mail.gmail.com>
Date: Wed, 21 May 2008 10:22:25 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1211313203.31009.8.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<200805081153.24513.isaacmarcos100010@gmail.com>
	<1210284927.9311.9.camel@dv>
	<200805120946.44036.isaacmarcos100010@gmail.com>
	<b6a2187b0805200937v51a4b53ake64463fde48cd8cc@mail.gmail.com>
	<1211313203.31009.8.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe gets a segfault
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
X-List-Received-Date: Wed, 21 May 2008 02:22:34 -0000

On Wed, May 21, 2008 at 3:53 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Wed, 2008-05-21 at 00:37 +0800, Jeff Chua wrote:
>
>> I'm seeing a similar segmentation fault today on a new Dell R200
>> (quad-core). The same version (everything the same) works on my
>> dual-core X60s.
>>
>> Command is 'grub-probe -d /dev/sda14'
>>
>> Using an older CVS version from February works fine. I'll need to
>> verify further as the older grub version is run on 2.6.25-rc and now
>> I'm in 2.6.26-rc3. Don't know whether that makes a difference. And
>> partition is reiserfs.
>
> The original report was about a segfault due to a RAID partition
> mistaken for an LVM partition.  I don't see any information in your
> report suggesting that your case is similar.

Sorry. But, I got segmentation fault and I don't know why. But I dig
into it when I get back to office tomorrow.

Thanks,
Jeff.


