Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o63Sg-0003pK-GQ
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2022 01:08:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1o63SZ-0003kg-SE
 for grub-devel@gnu.org; Tue, 28 Jun 2022 01:08:23 -0400
Received: from mail-4323.proton.ch ([185.70.43.23]:60057)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1o63ST-0001sf-Pm
 for grub-devel@gnu.org; Tue, 28 Jun 2022 01:08:21 -0400
Date: Tue, 28 Jun 2022 05:07:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1656392872; x=1656652072;
 bh=FoJ82FnR2ntvQLnh6Bl6lvLyqKIOWgN1AOWcT81cBeU=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID;
 b=P9fisq+TXH2i+4WHcNLoN8T/mxQGJtRvOmso+2hQQP4oY5ieSE7EczQYywMk/FaoM
 /ABCU33x6ymC3jheQ2qAG9phCUOVunTb7HmNcq5F6mU92H9XJ4YP0uP/HvUuuiBFiq
 +ZkBtfJbKpqbLbDyz9r7FExqHdRHJAvJgbgthukU2DjJg8qQC7qZ4It5oHuib1AWhS
 cU0pP7geVctSh+3WAMpPaZKApG0n/Ia9vcEBpEmHBVFGhSXU14PAjRZzWNLS10qX/i
 bEm9qBWxw/CQK2I+/slR4lu4Mp635xjBNISuiN1BEZmqGcPMegaB2Ec0GIiHH5fxtg
 mG8s9QZ+qAGkQ==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: Re: [PATCH v3 1/1] plainmount: Support plain encryption mode.
Message-ID: <GYqdy8gJSSCnXIuLRpX9HQtQ6YQ8IXuKvHjfUa4HeQjCGgxU43MBowlYdsvz1QoHz64xjUyGiOab3Xpnm75U9gNoHcS3RG9kICkaQ6mDs-Y=@fomin.one>
In-Reply-To: <20220626162028.4cec8a7a@crass-HP-ZBook-15-G2>
References: <SoYjMzHStRHhg6kisVGaVuS2crh-D4eKOEv0hTJDMXqhCcYGbWeuYL6GdwEuCRbIQoIm-m-6ZCRv9j_KYJ205ly0h3W1Zx-MAvF0NmmgjUI=@fomin.one>
 <20220624195541.1bf8fd17@crass-HP-ZBook-15-G2>
 <f-FjdHBuLSYMIKzdca2JR7VzqFoH9G_KHPFSp79JXv1uMrvrXwTyMqjBdT1ojFdKgh961KOndbeF4HdMq7OwwH79EFnsLEf7usESC27oqZ4=@fomin.one>
 <20220626162028.4cec8a7a@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 28 Jun 2022 05:08:24 -0000

------- Original Message -------
On Sunday, June 26th, 2022 at 9:20 PM, Glenn Washburn <development@efficien=
tek.com> wrote:
>
>
> On Sun, 26 Jun 2022 13:37:07 +0000
> Maxim Fomin maxim@fomin.one wrote:
>
> > ------- Original Message -------
> > On Saturday, June 25th, 2022 at 12:55 AM, Glenn Washburn development@ef=
ficientek.com wrote:
> >
> > > Hmm, I wasn't suggesting this be added. I hope you didn't think I was
> > > suggesting this. What I was suggesting was that the block list syntax
> > > already supported in GRUB for device paths be used, not creating a ne=
w
> > > block list syntax just for this command. You shouldn't need to add an=
y
> > > new code for what I was suggesting.
> > >
> > > For instance, if you know that your plain mount volume is on device
> > > (hd0) at offset 1M and have a keyfile at (hd1)/path/to/keyfile where
> > > the key material is offset 35235 bytes into that file you would use:
> > >
> > > loopback cplain0 (hd0)2048+
> > > plainmount -c ... -s ... -d (hd1)/path/to/keyfile -O 35235 (cplain0)
> > >
> > > If the keyfile data is on disk (hd1) at offset 16708 (16*1024 + 324),
> > > then use:
> > >
> > > plainmount -c ... -s ... -d (hd1)32+ -O 324 (cplain0)
> > >
> > > or
> > >
> > > plainmount -c ... -s ... -d (hd1)+ -O 16708 (cplain0)
> > >
> > > Here the '+' is needed after (hd1) to turn it into a file because -d
> > > should only take a file. It would be nice to have (hd1) be treated as
> > > (hd1)+ when used as a file, but that would be a different patch.
> > >
> > > The drawback to what I'm suggesting is that you can't do "-d
> > > (hd1)16K+". This could be something interesting to add to GRUB
> > > blocklist syntax, but as a separate patch.
> > >
> > > I believe there's also a confusion here on the usage of blocklist
> > > syntax. Blocklist syntax is about specifying a range of blocks, not a=
n
> > > offset or specific block number. So for instance, "(hd1)+16" means
> > > blocks 0-15, a total of 8K bytes, so bytes past 8K are unreadable. On
> > > the other hand, "(hd1)16+" means blocks 16 to end of device. I think =
the
> > > latter is what you want.
> >
> > ...
> >
> > > > +/ Read keyfile as a disk segment */
> > > > +static grub_err_t
> > > > +plainmount_configure_keydisk (grub_cryptodisk_t dev, char *keyfile=
, grub_uint8_t *key_data,
> > > > + grub_size_t key_size, grub_size_t keyfile_offset)
> > >
> > > I don't think this function should exist either. Using GRUB's already
> > > existing blocklist syntax (see example above) and with -O for
> > > specifying keyfile offset, we don't need this.
> >
> > ...
> >
> > > > + / Configure keyfile/keydisk/password */
> > > > + if (cargs.keyfile)
> > > > + if (cargs.keyfile[0] =3D=3D '/' ||
> > > > + (grub_strchr (cargs.keyfile, ')') < grub_strrchr(cargs.keyfile,'/=
')))
> > > > + err =3D plainmount_configure_keyfile (dev, cargs.keyfile, cargs.k=
ey_data,
> > > > + cargs.key_size, cargs.keyfile_offset);
> > > > + else
> > > > + err =3D plainmount_configure_keydisk (dev, cargs.keyfile, cargs.k=
ey_data,
> > > > + cargs.key_size, cargs.keyfile_offset);
> > >
> > > We shouldn't support sending a device as a keyfile and only support
> > > files. As noted above, if the keyfile data is only accessibly via som=
e
> > > blocks on a disk device, then use the builtin blocklist syntax
> > > potentially with the -O keyfile offset.
> > >
> > > Glenn
> >
> > I don't quite understand this. Irrespective of how device argument is s=
ent (and syntax used),
> > processing device blocks in 'configure_keyfile()' differes from process=
ing a file. I tested
>
>
> This isn't making sense to me. The function
> plainmount_configure_keyfile(), which I presume you are referring to
> above, uses grub_file_open(), so it expects a file-type argument (which
> is a (dev)/path/to/file path or (dev)N+M blocklist). How does this
> differ from processing a file?

I wanted to say 'configure_keydisk' instead of 'configure_keyfile'. But the=
 comment below shows
you understood my point.

> > grub_file_open() on a loopback device and it does not work. It makes se=
nse, because neither
> > '(hdx,gpty)NNN+' nor a loopback node on top of it is a file. So, I thin=
k that supporting
>
>
> Yes, grub_file_open() does not open raw devices (although I think it
> should). However, you also seem to say that '(hdx,gpty)NNN+' is not a
> file, which I take to mean that it can not be opened by
> grub_file_open(). But look at the source for grub_file_open() in
> grub-core/kern/file.c (search for the comment with the word
> "blocklist"). There you will find that grub_file_open does open
> blocklists, so blocklists can be used where file paths are used.

After rechecking this issue it seems 'grub_file_open()' indeed supports blo=
cklist syntax.

> > blocks on disk requires some additional code in 'configure_keyfile()'. =
Perhaps you mean moving
> > 'configure_keydisk()' code inside 'plainmount_configure_keyfile()' and =
removing it definition?
>
>
> Nope, I'm saying to get rid of plainmount_configure_keydisk()
> completely. I haven't precisely tested this case, so I'm not 100%
> certain of the above, but I'm over 90% certain that its true.
>
> For instance, note that the cat command uses grub_file_open() and the
> following works: cat (dev)+1.

I will completely remove 'configure_keydisk' as it is not necessary.

One more point - are you sure the '-O' option mentioned in the previous ema=
il is really needed if
the keyfile offset can be specified with the blocklist syntax? It looks str=
ange not to have '-o' option for
encrypted device (relying on loopback file with blocklist syntax) but havin=
g '-O' option for keyfile offset
(which can be specified with blocklist syntax too - in this case even witho=
ut loopback).

Also, I am thinking whether it will be easier from the user perspective to =
support blocklist syntax (without
loopback) for device argument too - having the same syntax for device and o=
ffset arguments is more clear.
However, it will works only if 'grub_file_t' provides interface to 'grub_di=
sk_t' object which is needed for
cryptodisk to read encrypted data. I didn't look at it, but if it works, th=
e command syntax can be simplified
to blocklist syntax for both device and offset argument.

Best regards,
Maxim Fomin

