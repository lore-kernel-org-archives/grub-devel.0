Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2Oja-0005QX-7z
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 06:54:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2OjY-0005QS-L5
	for grub-devel@gnu.org; Sat, 31 May 2008 06:54:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2OjW-0005QG-5r
	for grub-devel@gnu.org; Sat, 31 May 2008 06:54:47 -0400
Received: from [199.232.76.173] (port=35516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2OjW-0005QD-01
	for grub-devel@gnu.org; Sat, 31 May 2008 06:54:46 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:43960)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K2OjV-0007aB-Dm
	for grub-devel@gnu.org; Sat, 31 May 2008 06:54:45 -0400
Received: by ti-out-0910.google.com with SMTP id u5so115624tia.10
	for <grub-devel@gnu.org>; Sat, 31 May 2008 03:54:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=rhNVPLZ4gJ0CMlTFXmNVc1BR/RgwrIrkeqbxa90/3rc=;
	b=wT9ol+RzaeJV9gDi8J7PbrW6KU0wkPFouixf57IP/QNwWdcDX+FTPVP3NSIM15w/QV0heK/sYQoPOMhGDtS0y3+hrvy8tjsnny+JfTCM7p8uQuH5hVYRKG1E6RRjIT/dGB4CqYb9fHSPSOFqpcco8ShsVmwsCC7SkLT0wjK2NJo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CJ4ji5s8rB+xDlcNQ4ifgTazHudoBWLsKCqPNZ0Am8wpVP1B2n54DSTbz/e7DIxv8RQDroXKa0aI/NY3GZh3lxsrr6A2qlbnsXY+nwfBRs/K8XUXCb/k98AbXGrqVOy1FYI2uOG+7aYj06uYLJxvS83AqmaygL0yLeSBrzzYb/A=
Received: by 10.110.46.3 with SMTP id t3mr900605tit.33.1212231283216;
	Sat, 31 May 2008 03:54:43 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 31 May 2008 03:54:43 -0700 (PDT)
Message-ID: <ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
Date: Sat, 31 May 2008 18:54:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080531101042.GF6619@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Environment block support for grub2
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
X-List-Received-Date: Sat, 31 May 2008 10:54:49 -0000

On Sat, May 31, 2008 at 6:10 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> Different platform use grub_machine_get_envblk to return a pointer to
>> the name=value area of environment block. In main.c, it uses
>> grub_parse_envblk to walk through the list and assign values to
>> variables.
>>
>> I also replace grub_machine_set_prefix with grub_machine_set_root. As
>> it seems strange to compute the prefix in grub_machine_set_prefix, and
>> then split it in grub_set_root_dev to get the root device. Now,
>> grub_machine_set_root set the root directly, and in grub_set_root_dev,
>> it uses root and rdir to generate the prefix.
>
> Note that root and prefix don't necessarily have to point at the same device.
>
> prefix always points at the directory containing GRUB modules etc, and is
> needed at initial stage.  root is used later on by grub.cfg to access our
> payload (I think our current use of root to initialise prefix is gratuitous
> and could better be avoided).
>
> Since for initialising root we don't have any problem, as we can use all
> the fancy stuff grub.cfg allows, unless I missed something I think it's
> better if at this stage we just focus on prefix.
>

The root is assigned in the initialization phraze. Currently, it's
done this way:

machine_machine_init -> calculate root device, then set variable
prefix using root and grub_prefix.

modules initialization

grub_set_root_dev -> Use variable prefix to get the root variable.

Load normal.mod

As you can see, it first create prefix, then split it to find root. At
the end of grub_set_root_dev, prefix and root will point to the same
device. This also make it different to change the root setting in
findroot, which is run in modules initialization stage. We must split
prefix to find the root directory, and use the new root to form a new
prefix. The prefix would later be split again to find root, what a
mess.

The new method:

machine_machine_init -> calculate root device, then set root variable directly.

Load variable in the environment block

modules initialization

findroot

more modules initialization

grub_set_root_dev -> Use variable root to get the root prefix.

Load normal.mod

The end result would be the same, but the new method is cleaner, and
allows overwrite of the root and rdir variable using environment block
and findroot.

>> grub-mkimage will initialize the environment block with one item:
>> rdir=/boot/grub
>>
>> Second, use grub-editenv to set the uuid or label of the root device.
>> For example:
>
> Would it be simpler if grub-mkimage embedded an initialised environment
> block directly?

I think it's better to have a seperate tool to do this. Besides,
grub-editenv can also be used to manage external environment block
file, which is used to load/save persistent variable like default.

-- 
Bean


