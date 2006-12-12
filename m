Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuG6o-0002rM-Nb
	for mharc-grub-devel@gnu.org; Tue, 12 Dec 2006 17:28:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuG6n-0002pt-0x
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:28:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuG6l-0002no-3M
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:28:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuG6k-0002nP-IC
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:28:18 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuG6k-00013r-Aj
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:28:18 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 689703CD0BB6D
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 02:25:28 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 23DA43CD0BB68
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 02:25:28 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 12 Dec 2006 23:28:16 +0100
User-Agent: KMail/1.8.2
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<20061027040907.GA2485@saphi> <1165622551.23364.66.camel@basalt>
In-Reply-To: <1165622551.23364.66.camel@basalt>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612122328.16322.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.088205, version=0.17.2
Subject: Re: identifying module types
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
X-List-Received-Date: Tue, 12 Dec 2006 22:28:21 -0000

On Saturday 09 December 2006 01:02, Hollis Blanchard wrote:
> On the consumer side of multiboot (in this case Xen), we need to loop
> over the tags, and when we find a module tag, how do we know which it
> is? The Multiboot2 spec tells us "The order of modules is not
> guaranteed." (Why not?)

Because the spec does not know how modules are loaded by a boot loader at all. 
It does not know how to configure a boot loader. It does not know whether it 
is possible to interact with a boot loader at runtime. On the assumption in 
the spec, all we can say is that it is recommended that modules are loaded in 
the order specified by the user, if possible. We may not say "must" here.

> One option is a fixed-length encoded field, say 32 bytes wide. To avoid
> namespace collisions, we could require that projects prefix types with
> their project name, which must be at least 4 bytes.
>
> Another alternative would be a NULL-terminated string, which would
> appear in memory just before the NULL-terminated command line, e.g.
> 	x e n \0 c o n s o l e = c o m 2 \0
> This is more flexible, but slightly more awkward on the consumer side:
> 	type = module_tag->text;
> 	cmdline = strchr(module_tag->text, '\0') + 1;

Isn't it easier to pass two strings rather than packing them to a single 
string?

type = module->type;
cmdline = module->cmdline;

Okuji


