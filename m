Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JzQ3O-0000h6-HH
	for mharc-grub-devel@gnu.org; Fri, 23 May 2008 01:42:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JzQ3L-0000gt-VB
	for grub-devel@gnu.org; Fri, 23 May 2008 01:42:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JzQ3J-0000gP-WA
	for grub-devel@gnu.org; Fri, 23 May 2008 01:42:54 -0400
Received: from [199.232.76.173] (port=49246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JzQ3J-0000g6-L3
	for grub-devel@gnu.org; Fri, 23 May 2008 01:42:53 -0400
Received: from nf-out-0910.google.com ([64.233.182.191]:10064)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <niraj17@gmail.com>) id 1JzQ3I-0006wP-UK
	for grub-devel@gnu.org; Fri, 23 May 2008 01:42:53 -0400
Received: by nf-out-0910.google.com with SMTP id c7so230727nfi.26
	for <grub-devel@gnu.org>; Thu, 22 May 2008 22:42:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=5aDfGzU7Q3Bhn4c8BAxzIThI9z8BQArQtHODxMlLkuE=;
	b=JdScIXuKGzhLoklI7pUXWUQaG6czoCk7gonW6Md4EKi725qYpm/Oy/I3OLJPa4D33qFvOhxFeIPF5s4Xr4ZlaNR2k3NUAp8JKM/JTi+ywC3ECHqYneSatEcecEXzUCCEU7rq5tWSyUN+cJWR9Zsz7LDGvo6j9dcmAByOOGbz3x8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IbGXc/ykO0wf0A23WBnF2anA7dRoF/FqiEpb+BPU1mt6VxGf5702qG+be1w42Ow9x/14iOckVmglFYEC0G99JPNBkVPm4qhzm+VPrKkvGhhmift0aPwJvaWHlr2eTpjTCuy1dWHYvtXHA73V/GQRI+DVK1pUchyP92P7kKD9poU=
Received: by 10.210.11.13 with SMTP id 13mr780054ebk.142.1211521367267;
	Thu, 22 May 2008 22:42:47 -0700 (PDT)
Received: by 10.210.119.12 with HTTP; Thu, 22 May 2008 22:42:47 -0700 (PDT)
Message-ID: <b82a89170805222242l79fe5fd8hc113ed1aff93e198@mail.gmail.com>
Date: Fri, 23 May 2008 11:12:47 +0530
From: "Niraj kumar" <niraj17@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200805221437.00408.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <b82a89170805210729y504c4dc0t9d77ac5e2948b860@mail.gmail.com>
	<200805221437.00408.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: ext4 support in grub2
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
X-List-Received-Date: Fri, 23 May 2008 05:42:56 -0000

On Fri, May 23, 2008 at 12:07 AM, Chris Knadle <Chris.Knadle@coredump.us> wrote:
> On Wednesday 21 May 2008, Niraj kumar wrote:
>> Hi,
>>
>> Just wanted to know if anybody is working on supporting ext4 or
>> are there any patches already?
>
>   Last I had heard, ext4 was supposed to be backwardly compatible with ext3,
> at least in _most_ respects (even if boot loader support is not one of them).

Well...I guess that's true if you are not using extents. Once you
start using extents
(by using -o extents option in mount), the disk layout of filesystem becomes
incompatible.

> If you've verified that booting to ext4 directly does not work, then
> obviously the next backup option is to use a /boot partition using another
> filesystem that grub2 does support, at least until grub2 has ext4 support.

Oh ...yeah. I have solved my personal problem by using another
filesystem for /boot.

But, I wouldn't mind getting my hands dirty with grub2 code and try to add ext4
support, unless somebody else is already working on it.

-Niraj


