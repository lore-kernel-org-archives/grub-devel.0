Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RuRkw-0005sY-S7
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2012 11:49:30 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35390)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRku-0005sM-1H
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:49:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRks-0006FJ-2Q
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:49:27 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:41548)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRkr-0006FE-UR
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:49:26 -0500
Received: by obbta7 with SMTP id ta7so8916724obb.0
	for <grub-devel@gnu.org>; Mon, 06 Feb 2012 08:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=OJkY4JzYLLwDPBNnq8osln6p7h+X8bf6Pex/Gch1TEM=;
	b=I0pbac8Rt/e4/F8JS6LBeW5z7jJpVyUrAj5+CAjKYU5IlCNu3gfG9bcGYdbN3h3vP6
	WRkM7vhthjT7GhX8qIubkHokMu/GHO8YkxxjWhZLjWavoiJUPCFfaUURhshBmAdtmGY2
	WhZXxaFXCo7CyW+I6HvXC092JQfCzocTUFP+8=
Received: by 10.182.38.70 with SMTP id e6mr17417449obk.13.1328546965261; Mon,
	06 Feb 2012 08:49:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Mon, 6 Feb 2012 08:49:05 -0800 (PST)
In-Reply-To: <CAMPnHXztZ3zHTKPeskCefSObSsh+xB2yYzk9pS7a9he8H3ZtEg@mail.gmail.com>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
	<CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
	<CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
	<20120206163814.GB32368@srcf.ucam.org>
	<CAMPnHXztZ3zHTKPeskCefSObSsh+xB2yYzk9pS7a9he8H3ZtEg@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Mon, 6 Feb 2012 22:19:05 +0530
Message-ID: <CAMPnHXxxUibg-7U7fh3X-zw_d7xsbSLv1Luec_HgroLqaPwwiA@mail.gmail.com>
Subject: Re: [PATCH V2 3/3] Update Linux loader to follow the kernel's
	preferences
To: Matthew Garrett <mjg59@srcf.ucam.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Feb 2012 16:49:29 -0000

On Mon, Feb 6, 2012 at 22:10, Keshav P R <the.ridikulus.rat@gmail.com> wrote:
> On Mon, Feb 6, 2012 at 22:08, Matthew Garrett <mjg59@srcf.ucam.org> wrote:
>> On Mon, Feb 06, 2012 at 10:00:30PM +0530, Keshav P R wrote:
>>> loader/i386/pc/plan9_module-plan9.o `test -f 'loader/i386/pc/plan9.c'
>>> || echo './'`loader/i386/pc/plan9.c
>>> loader/i386/pc/plan9.c: In function 'grub_cmd_plan9':
>>> loader/i386/pc/plan9.c:420:9: error: too few arguments to function
>>> 'grub_relocator_alloc_chunk_addr'
>>> ../include/grub/relocator.h:34:1: note: declared here
>>> loader/i386/pc/plan9.c:451:9: error: too few arguments to function
>>> 'grub_relocator_alloc_chunk_addr'
>>> ../include/grub/relocator.h:34:1: note: declared here
>>> make[3]: *** [loader/i386/pc/plan9_module-plan9.o] Error 1
>>>
>>>
>>> with all the three V2 patches applied in order (didn't try V1). No
>>> error in x86_64-efi compile.
>>
>> Sigh. Sorry, I missed that the plan9 loader had been added. Just add a 0
>> as an additional argument to grub_relocator_alloc_chunk_addr() in
>> plan9.c.
>>
>
> Any other files that require this change?
>

After applying the patch, "git grep -n
grub_relocator_alloc_chunk_addr" shows, among them the to-be-changed
files (I think)

grub-core/loader/i386/coreboot/chainloader.c:71:  err =
grub_relocator_alloc_chunk_addr (relocator, &ch,
grub-core/loader/i386/pc/chainloader.c:168:    err =
grub_relocator_alloc_chunk_addr (rel, &ch, 0x7C00,
grub-core/loader/i386/pc/chainloader.c:173:    err =
grub_relocator_alloc_chunk_addr (rel, &ch,
grub-core/loader/i386/pc/plan9.c:419:    err =
grub_relocator_alloc_chunk_addr (rel, &ch, GRUB_PLAN9_CONFIG_ADDR,
grub-core/loader/i386/pc/plan9.c:450:    err =
grub_relocator_alloc_chunk_addr (rel, &ch, GRUB_PLAN9_TARGET,
grub-core/loader/i386/pc/pxechainloader.c:133:    err =
grub_relocator_alloc_chunk_addr (rel, &ch, 0x7c00, imagesize);


>> --
>> Matthew Garrett | mjg59@srcf.ucam.org

