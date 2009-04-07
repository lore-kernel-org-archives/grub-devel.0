Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrArr-0007pg-Nn
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 08:57:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrArl-0007n5-PZ
	for grub-devel@gnu.org; Tue, 07 Apr 2009 08:57:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrAri-0007ld-67
	for grub-devel@gnu.org; Tue, 07 Apr 2009 08:57:22 -0400
Received: from [199.232.76.173] (port=53599 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrArf-0007l3-Uz
	for grub-devel@gnu.org; Tue, 07 Apr 2009 08:57:21 -0400
Received: from qw-out-1920.google.com ([74.125.92.146]:40716)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dallas.a.clement@gmail.com>) id 1LrArd-0005mN-AX
	for grub-devel@gnu.org; Tue, 07 Apr 2009 08:57:18 -0400
Received: by qw-out-1920.google.com with SMTP id 5so1905889qwf.24
	for <grub-devel@gnu.org>; Tue, 07 Apr 2009 05:57:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9amOK0sdtHgCCKLModIj4KUj4Eiry56pWkVUEbhoa6s=;
	b=Gnxm0XTqobjzNkNw5Ew189yoogmmJGHIGT+GavOh1huk5Bu8DYJRYdFLC8uuVFvmh2
	WLD4sbrN0UL9tIm5MxTFro13Hk/jeubYET/ic1cUmJ+rBdXVFoALXHcVQowiDHMn0xRn
	iKpp/Db2cMDyqjFJaOQi04z3q+BDgsCidF0OU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=q+3mtMhZfghe3KrVps0xPosd0M6zJpnV70Zm1uwzSenVapu7WhXDB/0EWqlSEfib0I
	23ChQCqJa1xkIRHo0RoE2XCHpiejj9Hn+wsPIRsZvJ8FVCtoVf3aWp0ee7gkDS3+VN7i
	vtSr5n6ojzkO/tvAmF5Ygg90VX+KdfkTzx24w=
MIME-Version: 1.0
Received: by 10.220.92.80 with SMTP id q16mr196327vcm.58.1239109035558; Tue, 
	07 Apr 2009 05:57:15 -0700 (PDT)
In-Reply-To: <1239005881.3527.0.camel@fz.local>
References: <801b48df0904052047w45f3de40u752f002c92b09e20@mail.gmail.com>
	<1238989953.32736.27.camel@mj> <1239005881.3527.0.camel@fz.local>
Date: Tue, 7 Apr 2009 07:57:15 -0500
Message-ID: <801b48df0904070557m3ed7371fk7f7ed8085a5d78bb@mail.gmail.com>
From: Dallas Clement <dallas.a.clement@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 and network boot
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
X-List-Received-Date: Tue, 07 Apr 2009 12:57:27 -0000

Unfortunately, my motherboard does not support PXE boot.  It's a Via
C7 (i686) mini-ITX board.  Grub2 was working really great for me, I
just need to be able to either TFTP or NFS boot to 1) ease development
2) provide a firmware recovery mechanism

Migrating to U-Boot seems like overkill.  Do you guys have any other
recommendations?

Thanks,
Dallas

On Mon, Apr 6, 2009 at 3:18 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Sonntag, den 05.04.2009, 23:52 -0400 schrieb Pavel Roskin:
>> On Sun, 2009-04-05 at 22:47 -0500, Dallas Clement wrote:
>> > Hello All,
>> >
>> > Forgive me for asking a newb question, but could someone please tell
>> > me how to configure grub2 to do either a TFTP or NFS boot?  I am
>> > assuming this functionality exists in grub2.
>> >
>> > I'm working with a 686 processor and a Realtek 8169 PHY.
>>
>> GRUB2 has no networking support yet.  It is planned, but the current
>> status is "looking for members": http://grub.enbug.org/Subprojects
>>
> It supports though PXE so you can load grub2 via PXE and then load files
> from a tftp server.
> See the wiki at http://grub.enbug.org/PXEBOOT
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


