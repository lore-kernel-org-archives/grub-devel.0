Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1feS-0003uq-Ke
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 06:46:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1feQ-0003tK-Gv
	for grub-devel@gnu.org; Thu, 29 May 2008 06:46:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1feP-0003ss-TX
	for grub-devel@gnu.org; Thu, 29 May 2008 06:46:30 -0400
Received: from [199.232.76.173] (port=48093 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1feP-0003sp-Lh
	for grub-devel@gnu.org; Thu, 29 May 2008 06:46:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:50991)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K1feO-0008HB-A3
	for grub-devel@gnu.org; Thu, 29 May 2008 06:46:28 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3382256tia.10
	for <grub-devel@gnu.org>; Thu, 29 May 2008 03:46:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=LRd2ailjTLYDHoIRPPjz7I2JGWKKWxRsjEWaHdr7fEY=;
	b=f1mLEZONhCGboCxvSk9t89sCvGiFgo8YyU0W+2CWMhPmpV+3Qqvsvf9d0dnl3IRPWGhuGsali0wV3nXqSDA7IDzRRaiIqfrejI823U8gyFjX6wcS+fp3pDAPFzDl+TS3+vS0JzdVjrV0jfyVnUoxf2BgSBOqnSLK2GCVWH9w3g0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=libSDcE/kW+kwoTss31aSBrwPDqo7GQcXIw+P4hqIcCQ46cXTpdiy2Flw28t6mDJSs+fxlOEDKsmssm//xY2LybdkheVkiMFnfVG6vgk/JE/s28MuhP6ityHYxDXQTbDp8FXFzL2iiMy/dVYjPvwQR3gUtBeJVCWIYot+bgI0xs=
Received: by 10.110.60.2 with SMTP id i2mr533985tia.0.1212057985907;
	Thu, 29 May 2008 03:46:25 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 29 May 2008 03:46:25 -0700 (PDT)
Message-ID: <ca0f59980805290346v40ba9e26vf29ace2ec88462c@mail.gmail.com>
Date: Thu, 29 May 2008 18:46:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080529095812.GA28156@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805200322q7415b242mf4f3fd6ba4cc3401@mail.gmail.com>
	<20080528135402.GE26495@thorin>
	<ca0f59980805280753q5f51ce75h88899815958620c9@mail.gmail.com>
	<20080529095812.GA28156@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Scan root device dynamically at startup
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
X-List-Received-Date: Thu, 29 May 2008 10:46:30 -0000

On Thu, May 29, 2008 at 5:58 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, May 28, 2008 at 10:53:07PM +0800, Bean wrote:
>>
>> In function grub_set_root_dev (main.c), it uses prefix to calculated
>> root, so setting prefix is sufficient.
>>
>> About the name, well, findprefix works for me too.
>>
>> > Also, what this module is doing looks very similar to "search --set".  Did
>> > you check if search command can be used for what you want?  (or otherwise
>> > adapted)
>>
>> The findroot module is used to locate normal.mod. But search is a
>> command, it can only be used after normal.mod has been loaded.
>
> I've been thinking a bit more about this, and my impression is that it the
> approach is quite ad-hoc.  For example, some similar problems that this
> solution wouldn't solve, but that a very similar solution would:
>
>  a- normal.mod was built into grub.elf (perhaps because the firmware can load
>    big files).  Then the problem is finding grub.cfg instead of normal.mod.

If the firmware support large image file, then it's no problem. For
image ~ 64K, we can include normal and some basic command. But for
image ~ 32K (like vista boot loader), it can only contain kernel and
one of the file system driver.

>
>  b- User has a disk liing around which happens to have a normal.mod from
>    an earlier version of grub (let's assume different ABI).  Turns out this
>    disk is used for something else and can't be supressed.  A solution could
>    be to use UUIDs for the search, but that can't always work since we need
>    a "smart" install process that can probe for them (unlike in the situation
>    you described -- I can't imagine doing fancy stuff in bare-bones Vista).
>

I think this is the most convenient way of installing grub2 in vista.
User don't need any customization. They just add the entry and copy
/boot/grub to any supported partition. Besides, our driver currently
don't support UUID, and some partition doesn't have UUID (like FAT).

>  c- Search for normal.mod was ok, but then this particular port of grub can't
>    accept the prefix variable from your module, because it already got this
>    variable from the firmware (OFW does this).  And the variable from firmware
>    happens to be completely unusable.

The module initialization code is run in grub_load_modules (), It's
before the platform code  grub_machine_set_prefix (). If findroot has
find the prefix, it won't use the firmware value anymore.

> I think a solution that would fit well here is to use memdisk to embed a
> grub.cfg.  Then in each situation we could have a different grub.cfg script
> that finds appropiate prefix using the search command.

memdisk is not so useful in such situation. grub.cfg need normal.mod
for its script engine. So we need to embed normal.mod. and at least
search.mod. Such image is well above 32K limit.

-- 
Bean


