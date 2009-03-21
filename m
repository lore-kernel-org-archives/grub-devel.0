Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ll45j-00009J-3d
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 12:30:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ll45f-00008u-Q2
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:30:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ll45a-00006K-LV
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:30:31 -0400
Received: from [199.232.76.173] (port=33550 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ll45a-000068-F6
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:30:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:36176)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ll45a-0004nD-0m
	for grub-devel@gnu.org; Sat, 21 Mar 2009 12:30:26 -0400
Received: by ti-out-0910.google.com with SMTP id y8so888549tia.10
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 09:30:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=icaP8bADtwXGGdopEQUF0sC7Obb9n8iRwOdWBtXfdBY=;
	b=JxBFw69Zgz0VwjPyb8A4T5JdC3Jl+F0+emqysey+cKQR1t27W5QPQFo3QeB59G6757
	1aAONctKQfxcfmEyD4itogPOzOXhmXW/e9nTTTGKI999RRnM9ZJsMOBKVzBpZJCo1n+G
	0dJVcsUriqHIsTg7ZWD6V/HWKk/cMkQno0loM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NtiNX6GkCHdy78m74ePMc1ADHdKNlye/Yfg5X8+kbLSxDkUIQmcXzxnLQBXw0C4Arb
	tsIxAwJVn+fnPUV2nuduYRgN3y5c6poQCd4aJ17lmEBoMjDDCKvxbMMSNNj7kBV09snU
	Bv8PgYUCeyAfwIv/KlajNKy2or8417NtMMuyA=
MIME-Version: 1.0
Received: by 10.110.3.15 with SMTP id 15mr7924200tic.0.1237653023881; Sat, 21 
	Mar 2009 09:30:23 -0700 (PDT)
In-Reply-To: <acc911d90903210849i4ab80572t1026326ca842dc@mail.gmail.com>
References: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
	<acc911d90903210849i4ab80572t1026326ca842dc@mail.gmail.com>
Date: Sun, 22 Mar 2009 00:30:23 +0800
Message-ID: <ca0f59980903210930w705bab08n145638fae878f867@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New frame buffer detection algorithm and loadrom
	command for efi platform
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
X-List-Received-Date: Sat, 21 Mar 2009 16:30:32 -0000

On Sat, Mar 21, 2009 at 11:49 PM, step21 <flo@terrorpop.de> wrote:
> nice ... will try to test this asap.

Hi,

Oh btw, there is still problem concerning the nvidia card, intel and
ati cards should be all right.

-- 
Bean


