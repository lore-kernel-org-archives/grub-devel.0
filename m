Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muLOv-0001ol-HZ
	for mharc-grub-devel@gnu.org; Mon, 06 Dec 2021 16:19:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lukasz@hawrylko.pl>)
 id 1muJMH-0005Tp-Dw
 for grub-devel@gnu.org; Mon, 06 Dec 2021 14:09:05 -0500
Received: from hawrylko.pl ([54.37.138.145]:57156)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lukasz@hawrylko.pl>)
 id 1muJMF-0000gA-Aj
 for grub-devel@gnu.org; Mon, 06 Dec 2021 14:09:05 -0500
Received: from shaman-lnx.local (apn-46-215-111-233.dynamic.gprs.plus.pl
 [46.215.111.233])
 by hawrylko.pl (Postfix) with ESMTPSA id F13F340600;
 Mon,  6 Dec 2021 20:08:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hawrylko.pl;
 s=201812; t=1638817739;
 bh=dmoeNDTZHNdq5yol5ApHLufz59wAP+SrHrKSTkNH+4Y=;
 h=Subject:From:To:Date:In-Reply-To:References:From;
 b=eF+a+sThtDtBIhRRPAHaUZ9vzDpW8k3nJ4ZqfunmrQVvWXxG3O2wdaEAJZ7EPj3c1
 Sab03oa/6LxCj3Ote3DaS16ecgsIz6L6FIJj9ZG6ImhgLXOkT2/uQk29ZSYd9jinQJ
 jjDRPxFQh0YQL3haPQuIoLuRcf9TD3wuzTihky0wm0onwk7OIjUxVWu0XY2NsqkZmL
 C21z1mbwGeTnoQKp82E5VEmDwX1PzQVYo6L/+CuihTX8jtY+TXIEZx/4k2IDrOFcJF
 9yWZYOhU6EtWJ0kKnhMBJBLt5t7hTzt4w6hA67oAJF7pSyNhIXbLMFkTwp3mos2o6d
 8rcgebFQ480Iw==
Message-ID: <e35d1e3403bcc8799c13da612afb711800f02a13.camel@hawrylko.pl>
Subject: Re: [PATCH v3] multiboot2: Implement the new module load and
 preferences tag
From: =?UTF-8?Q?=C5=81ukasz_Hawry=C5=82ko?= <lukasz@hawrylko.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Date: Mon, 06 Dec 2021 20:08:58 +0100
In-Reply-To: <20210909164001.ccovm6slgfw5jaqm@tomti.i.net-space.pl>
References: <94ff59f2d22c6f1fcb06.1629124471@lhawrylk-desk.ger.corp.intel.com>
 <20210909164001.ccovm6slgfw5jaqm@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.42.1-1 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=54.37.138.145; envelope-from=lukasz@hawrylko.pl;
 helo=hawrylko.pl
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 06 Dec 2021 16:19:56 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Dec 2021 19:09:05 -0000

Hi Daniel

On Thu, 2021-09-09 at 18:40 +0200, Daniel Kiper wrote:
> > --- a/grub-core/loader/multiboot.c      Thu Jul 15 17:35:28 2021
> > +0200
> > +++ b/grub-core/loader/multiboot.c      Mon Aug 16 12:02:52 2021
> > +0200
> > @@ -363,12 +363,15 @@
> >                  int argc, char *argv[])
> >  {
> >    grub_file_t file = 0;
> > -  grub_ssize_t size;
> > +  grub_size_t size;
> 
> Why do you change this? If you need that change it requires an
> explanation and probably begs for separate patch.

This variable is initialised later by grub_file_size() that returns
uint64_t. Functions, where the variable is passed, also expect unsigned
value. I don't see any reason to keep it as signed and casts to
unsigned when it is used.

If you prefer to have this change is separate patch, I will do it.

> >  grub-core/loader/multiboot_mbi2.c
> > --- a/grub-core/loader/multiboot_mbi2.c Thu Jul 15 17:35:28 2021
> > +0200
> > +++ b/grub-core/loader/multiboot_mbi2.c Mon Aug 16 12:02:52 2021
> > +0200
> > @@ -75,6 +75,7 @@
> >  static void *elf_sections;
> >  static int keep_bs = 0;
> >  static grub_uint32_t load_base_addr;
> > +struct module_load_preferences grub_multiboot2_mlp;
> > 
> >  void
> >  grub_multiboot2_add_elfsyms (grub_size_t num, grub_size_t entsize,
> > @@ -114,6 +115,7 @@
> >    struct multiboot_header_tag *tag;
> >    struct multiboot_header_tag_address *addr_tag = NULL;
> >    struct multiboot_header_tag_relocatable *rel_tag;
> > +  struct multiboot_header_tag_module_load_preferences
> > *mod_load_tag;
> >    int entry_specified = 0, efi_entry_specified = 0;
> >    grub_addr_t entry = 0, efi_entry = 0;
> >    grub_uint32_t console_required = 0;
> > @@ -123,6 +125,7 @@
> > 
> >    mld.mbi_ver = 2;
> >    mld.relocatable = 0;
> > +  grub_multiboot2_mlp.relocatable = 0;
> 
> I would prefer if you use mld for this. Of course you have to rename
> members then, e.g. mld.mod_relocatable.

MLD is not a good place for this as it is not exposed to
grub_cmd_module(). It is allocated on stack inside
grub_multiboot2_load() and used only when processing multiboot2
command. I need a place where values obtained by parsing multiboot2
kernel header will be available during multiboot2 modules load.

Lukasz


