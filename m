Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RuRck-0003JX-0U
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2012 11:41:02 -0500
Received: from eggs.gnu.org ([140.186.70.92]:42729)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRcc-0003JP-SQ
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:41:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRcX-0004x6-1K
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:40:54 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:57443)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRcW-0004wz-UT
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:40:49 -0500
Received: by obbta7 with SMTP id ta7so8904874obb.0
	for <grub-devel@gnu.org>; Mon, 06 Feb 2012 08:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	bh=2Ad8nDTCZ86KVs65LkTMaOw8+uAUAkNFgT9wtHiVWGU=;
	b=qCwcdKReZEbzzPr9oPIXkmfsCYixOfaTGHVXPDpYGjazU3lDs0nC+jYPOwhjWdxl9v
	X363RiKdCsWzZBHkzzx5oBNP+G8WlTp+vZDLKzJ7myqw4HEFVeFjrmg6RTTde8si+Ezf
	NG20XTK/v1yubC4v2b1VvpzFb2GrBBvoROcV8=
Received: by 10.182.160.5 with SMTP id xg5mr17309328obb.53.1328546448308; Mon,
	06 Feb 2012 08:40:48 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Mon, 6 Feb 2012 08:40:28 -0800 (PST)
In-Reply-To: <20120206163814.GB32368@srcf.ucam.org>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
	<CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
	<CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
	<20120206163814.GB32368@srcf.ucam.org>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Mon, 6 Feb 2012 22:10:28 +0530
Message-ID: <CAMPnHXztZ3zHTKPeskCefSObSsh+xB2yYzk9pS7a9he8H3ZtEg@mail.gmail.com>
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
X-List-Received-Date: Mon, 06 Feb 2012 16:41:00 -0000

On Mon, Feb 6, 2012 at 22:08, Matthew Garrett <mjg59@srcf.ucam.org> wrote:
> On Mon, Feb 06, 2012 at 10:00:30PM +0530, Keshav P R wrote:
>> loader/i386/pc/plan9_module-plan9.o `test -f 'loader/i386/pc/plan9.c'
>> || echo './'`loader/i386/pc/plan9.c
>> loader/i386/pc/plan9.c: In function 'grub_cmd_plan9':
>> loader/i386/pc/plan9.c:420:9: error: too few arguments to function
>> 'grub_relocator_alloc_chunk_addr'
>> ../include/grub/relocator.h:34:1: note: declared here
>> loader/i386/pc/plan9.c:451:9: error: too few arguments to function
>> 'grub_relocator_alloc_chunk_addr'
>> ../include/grub/relocator.h:34:1: note: declared here
>> make[3]: *** [loader/i386/pc/plan9_module-plan9.o] Error 1
>>
>>
>> with all the three V2 patches applied in order (didn't try V1). No
>> error in x86_64-efi compile.
>
> Sigh. Sorry, I missed that the plan9 loader had been added. Just add a 0
> as an additional argument to grub_relocator_alloc_chunk_addr() in
> plan9.c.
>

Any other files that require this change?

> --
> Matthew Garrett | mjg59@srcf.ucam.org

