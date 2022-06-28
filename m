Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6IRd-0000zp-DL
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2022 17:08:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1o6IRb-0000yx-LP
 for grub-devel@gnu.org; Tue, 28 Jun 2022 17:08:23 -0400
Received: from mail-4317.proton.ch ([185.70.43.17]:31269)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1o6IRW-0007ob-UH
 for grub-devel@gnu.org; Tue, 28 Jun 2022 17:08:23 -0400
Date: Tue, 28 Jun 2022 21:07:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1656450475; x=1656709675;
 bh=2GmsQ6Aqlw1xFW3h8e7hAPoRpR+Lpo/lfZvNHn1a6ho=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID;
 b=h3xIPl90eDea6SzIG3X/K95VvmGzzW/twu5+FGY7eQbL/YgmC0mW1HyMgABb54h8v
 ePp+UvxO9uFB5vPSoxuiWlF+Gj1XV5aGnUOt3J2nC4k9AKtDWPjDPiFQSrI9fqJac3
 H7DqLYNwH6wk+XSETgX6HQjZToB1PPxYq6ZEJcfdqEhRzHGFs+D4e1Dum4khww+bG+
 IDJns8CvKUuGRqUSb4HCgTxKUFOQ5zcn23RQ5wjJPOkzBwT36Q8MlHpVvK6ySLDITA
 0p0dmyMbyJpj1Oz72x/RV6F2NZjIkRq4OCUSD+ZlywlYem1DcEjpTCgYQt+Kl2ezJj
 HC2mplbIAx9mA==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: Re: [PATCH v3 1/1] plainmount: Support plain encryption mode.
Message-ID: <UzzHUUiI2hxz4naLKBn7ew1OTbB3nMFEkkPlRM_OmO5LqR5tVspEVyFusBO7NcD64gPKPIn2CJPJrFqmyoP5mhmKvtrnYSx04ZoNRZyZppk=@fomin.one>
In-Reply-To: <20220628124613.21eba3cb@crass-HP-ZBook-15-G2>
References: <SoYjMzHStRHhg6kisVGaVuS2crh-D4eKOEv0hTJDMXqhCcYGbWeuYL6GdwEuCRbIQoIm-m-6ZCRv9j_KYJ205ly0h3W1Zx-MAvF0NmmgjUI=@fomin.one>
 <20220624195541.1bf8fd17@crass-HP-ZBook-15-G2>
 <f-FjdHBuLSYMIKzdca2JR7VzqFoH9G_KHPFSp79JXv1uMrvrXwTyMqjBdT1ojFdKgh961KOndbeF4HdMq7OwwH79EFnsLEf7usESC27oqZ4=@fomin.one>
 <20220626162028.4cec8a7a@crass-HP-ZBook-15-G2>
 <GYqdy8gJSSCnXIuLRpX9HQtQ6YQ8IXuKvHjfUa4HeQjCGgxU43MBowlYdsvz1QoHz64xjUyGiOab3Xpnm75U9gNoHcS3RG9kICkaQ6mDs-Y=@fomin.one>
 <20220628124613.21eba3cb@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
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
X-List-Received-Date: Tue, 28 Jun 2022 21:08:23 -0000

------- Original Message -------
On Tuesday, June 28th, 2022 at 5:46 PM, Glenn Washburn <development@efficie=
ntek.com> wrote:
> The reason that we need '-O', or keyfile offset, is because block
> syntax is for specifying block ranges, not byte ranges. Blocks are
> sized in the native GRUB block size, which is 512 bytes. If we do not
> have '-O', then keyfile data must be aligned on 512-byte boundaries,
> which I think is an unreasonable restriction.

Agreed.

> On the other hand, I don't think that a '-o' option is needed because
> restricting plainmount encrypted data to be 512-byte aligned seems a
> reasonable restriction. If the data is not 512-byte aligned, I suspect
> you're going to get poorer read/write performance. This is maybe not a
> problem for small plainmounts that may contain key material for
> unlocking other volumes. So I'm open to this being a desirable feature,
> and not dead-set against it.
>
> It would be interesting to verify that cryptsetup cannot create a
> LUKS1/LUKS2 volume where the data offset is not 512-byte aligned. I
> think this is true, but the LUKS2 standard has the offset in bytes, so
> its technically possible. If cryptsetup can create a volume where the
> encrypted data is not 512-aligned, then there's a good case for adding
> '-o'.

cryptsetup supports only 512 byte block alignment for LUKS1 and 512-4096 al=
ignment for LUKS2. Its offset parameter is specified in terms of the number=
 of 512 byte blocks.

> > Also, I am thinking whether it will be easier from the user perspective=
 to support blocklist syntax (without
> > loopback) for device argument too - having the same syntax for device a=
nd offset arguments is more clear.
>
>
> Do you mean "file argument" instead of "device argument" here? Because
> devices already support blocklist syntax.
>
> > However, it will works only if 'grub_file_t' provides interface to 'gru=
b_disk_t' object which is needed for
> > cryptodisk to read encrypted data. I didn't look at it, but if it works=
, the command syntax can be simplified
> > to blocklist syntax for both device and offset argument.
>
>
> I'm not sure I'm understanding this. Can you give some examples of what
> the new command syntax that you're thinking of might look like? How
> would blocklist syntax be used for the offset argument? That sounds
> like it could be confusing.
>
> Glenn
>

I was not saying about some new syntax for some device offset argument.
I am speaking about this:

loopback node (hd0,gpt2)2048+
plainmount node            -c aes-xts-plain64 -h sha512 // works
plainmount (hd0,gpt2)2048+ -c aes-xts-plain64 -h sha512 // currently - no

Currently the second command does not work without loopback, I am thinking =
about removing this limitation in plainmount.

Best regards,
Maxim Fomin

