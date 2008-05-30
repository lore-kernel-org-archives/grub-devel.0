Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K24cW-0006mU-Hf
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 09:26:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K24cV-0006mC-3n
	for grub-devel@gnu.org; Fri, 30 May 2008 09:26:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K24cT-0006ld-L8
	for grub-devel@gnu.org; Fri, 30 May 2008 09:26:10 -0400
Received: from [199.232.76.173] (port=46955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K24cT-0006lL-DT
	for grub-devel@gnu.org; Fri, 30 May 2008 09:26:09 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:6560)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K24cS-0003fz-ML
	for grub-devel@gnu.org; Fri, 30 May 2008 09:26:09 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3716292tia.10
	for <grub-devel@gnu.org>; Fri, 30 May 2008 06:26:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=K04/FuPLBdF6+EqCXIwzcVywEwwsVt9gf5rRsXwsIro=;
	b=rMABwa5mdBMO01KscmGAQyQB9xwFkMxwYjPBHGBbRVEvaLvegzgI52R2/Nd5La/9DZFj3Y2L0x1qwGKBOZSdWPj7CHlohjVV3tNN2HF35E1fSJ6yW42Ft3ilO8JyWl3OHsVUAn19tVLSM9oPltglYqaVX3TAqCbSajClpVzAduo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=WMvsrsfTNnIfp5krd31UkQhf705pWUyOneWRR6/TZ8wZaY1OcseOWPxWktjOeyAMuI8d1ivaQ91eJHMFye0fv3Nx/qarmfIJ3pQGUDaErDcEzpOoDD8zIWFSqYNRTuoeIKk1HXPxyuPEJVBrYwzBqfJfqbTaaMbRqhRTCmdjXBY=
Received: by 10.110.3.15 with SMTP id 15mr731836tic.15.1212153965919;
	Fri, 30 May 2008 06:26:05 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 30 May 2008 06:26:05 -0700 (PDT)
Message-ID: <ca0f59980805300626o69a58b69y3a74f18947d3a04@mail.gmail.com>
Date: Fri, 30 May 2008 21:26:05 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080530131453.GA962@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080529151336.GA6158@thorin>
	<ca0f59980805290950y3a44c921y3aadb9d2e2fd9c6d@mail.gmail.com>
	<20080529181709.GA26058@thorin>
	<ca0f59980805291149t7239364eybee8103677bda839@mail.gmail.com>
	<20080530104115.GA21035@thorin> <20080530131453.GA962@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UUID support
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
X-List-Received-Date: Fri, 30 May 2008 13:26:11 -0000

On Fri, May 30, 2008 at 9:14 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, May 30, 2008 at 12:41:15PM +0200, Robert Millan wrote:
>> >
>> > Here are some thought about how to store it. We can reuse the space
>> > occupied by prefix. Instead of one variable, we use zero-end strings
>> > like:
>> >
>> > path=/boot/grub \0 uuid=xxx-xxx-xxxx \0 \0
>> >
>> > We can also add other variable, for example, debug and default. debug
>> > is useful as it can show message before grub.cfg is loaded, and
>> > default is used to control the default menu entry. Other variable
>> > should be set in grub.cfg, as space is quite limited here.
>> >
>> > path=/boot/grub \0 uuid=xxx-xxx-xxxx \0 debug=all \0 default=1 \0 \0
>> >
>> > The space need to expand slightly, I guess something about 100 byte is
>> > more than enough. The whole block is prefixed by a magic number and
>> > block length, so that it's easy to locate by utility.
>> >
>> > This also solve the savedefault issue, we can add a command like this:
>> >
>> > save_env /path_to_core.img variable_name ..
>> >
>> > It finds the magic number, and store the value of selected variable in
>> > the embedded environment block.
>>
>> Then I suppose we could have a module that gets $uuid from environment and
>> searches for it to set $prefix?
>
> However, a problem with this is that it only works for i386-pc, untill we
> define a way to store this for each variant.
>
> Perhaps we could instead use memdisk to store it?  Rather than put a grub.cfg
> in memdisk, which would require builtin normal.mod, we could put a simpler
> file (let's call it 'env') with initial environment, in the binary format
> you describe.  Does that work?
>
> Then to support it in other platforms, we just need to implement memdisk in
> them.

We can use some function like grub_machine_get_env to return a pointer
to the environment block, and parse it in main.c. The env block is
string base, it can be used in any platform.

BTW, since you have changed the filesystem structure, you need to add
the uuid member to other fs modules as well, otherwise it will cause
compile error.

-- 
Bean


