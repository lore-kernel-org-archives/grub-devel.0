Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmhDN-0004V8-FW
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2020 12:55:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55474)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmhDK-0004TT-Pw
 for grub-devel@gnu.org; Tue, 08 Dec 2020 12:55:51 -0500
Received: from mail-oi1-x241.google.com ([2607:f8b0:4864:20::241]:41855)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmhDH-0005bv-Qv
 for grub-devel@gnu.org; Tue, 08 Dec 2020 12:55:50 -0500
Received: by mail-oi1-x241.google.com with SMTP id 15so9106270oix.8
 for <grub-devel@gnu.org>; Tue, 08 Dec 2020 09:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=ZMphs43/YuiQFe+7doIQiVDKB16Tz26fBmjsScO4d6I=;
 b=G/C+U3RpGcA4wHDCHNCTkCVg0c9IPa1bef2zTpMbGnJIAtn80QofOmAruHOXfi7+R9
 JUOD3jzMVKFKhFyEDl7nhXR7otig4KjcWnygkrvZTJzSVqgtDsQuGINEvoyEwezLLL/+
 4cpypWUq1aCitO+Hrh909h6ViQIgYZW0xJ27fV/PYo84Pw+galoSyGxqtiBu4pV7Pj5S
 s0yeGaS6APq0Jhhkg7eA25v6LgmPJqHRlgKUGJnbC6I5iBZF9ry48wFzB/iMQ4z/yPQ0
 3aWLZcF86aS66q2GvL5LwwHYujb3r8XCFTsu9omwQ5cio6Vfg/ELnwKus5TPe1d8SXub
 PE+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=ZMphs43/YuiQFe+7doIQiVDKB16Tz26fBmjsScO4d6I=;
 b=JfuQ0HAhrs3wsMopOW99Daxb/uoXwTetSpH7Zts54Umgrm1ApNXcArPR6QX+IJD+0l
 QX89kJ8je3qF7jHbBjBjbaghWatkG4ylK/wzRSU9lcOfTaC96irzVrc4WG0WCkv57/Y0
 0L5gIRmd2S7HBy9YHSzVFNHZK0AU06JRiYqu8WEFpQT7FLPzk5HxB4UYVSWfLTnyajgy
 CQrdNgFyajUviHUHYprJZm/yec9RQC4T1bzRAy1mKEVm3OxnAgx3aIYoe5extttDT01o
 3HXgeWwV57Du7toT9ocOIaktK66i2xiV3k2Ahf0xq12Qslb3g9H08sizN3j14qN+4/VX
 ycVA==
X-Gm-Message-State: AOAM530Ia/Bq6Oxu5k3HOZx9T9sftKjgezVy5Oc4V7cRsoK/0I7oS9ax
 FF18qsoZ8XKa2Wy6g3BcXzk9jg==
X-Google-Smtp-Source: ABdhPJxYrngCu57kkXlkqVci73ZhNAav/frZpyGfhc7KN5ewWD7AP5ZKBufL3HCL9LVBcnJCuPI33A==
X-Received: by 2002:aca:b256:: with SMTP id b83mr3693323oif.77.1607450146328; 
 Tue, 08 Dec 2020 09:55:46 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id n3sm3558719otj.46.2020.12.08.09.55.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2020 09:55:46 -0800 (PST)
Date: Tue, 8 Dec 2020 11:55:44 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH v7 05/17] luks2: Add json_slot_key member to struct
 grub_luks2_keyslot/segment/digest
Message-ID: <20201208115544.7c730002@crass-HP-ZBook-15-G2>
In-Reply-To: <X88fZ7GEEhHd6s/j@ncase>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <35f47644cdc76e65a5d51a625c4a790fc10b437c.1607098915.git.development@efficientek.com>
 <X8zcopHTv7CIzLGU@ncase>
 <20201207200239.dbxxfgaed74tiguc@tomti.i.net-space.pl>
 <20201207220644.49eebe57@crass-HP-ZBook-15-G2>
 <X88fZ7GEEhHd6s/j@ncase>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::241;
 envelope-from=development@efficientek.com; helo=mail-oi1-x241.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Dec 2020 17:55:51 -0000

On Tue, 8 Dec 2020 07:38:31 +0100
Patrick Steinhardt <ps@pks.im> wrote:

> On Mon, Dec 07, 2020 at 10:06:44PM -0600, Glenn Washburn wrote:
> > On Mon, 7 Dec 2020 21:02:39 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >=20
> > > On Sun, Dec 06, 2020 at 02:29:06PM +0100, Patrick Steinhardt
> > > wrote:
> > > > On Fri, Dec 04, 2020 at 10:43:34AM -0600, Glenn Washburn wrote:
> > > > > This allows code using these structs to know the named key
> > > > > associated with these json data structures. In the future we
> > > > > can use these to provide better error messages to the user.
> > > > >
> > > > > Get rid of idx variable in luks2_get_keyslot() which was
> > > > > overloaded to be used for both keyslot and segment slot keys.
> > > > >
> > > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > >
> > > > Personally, I'd have named them `json_slot_idx`. But you've
> > > > already done so much work on improving the code that I don't
> > > > want this to be the reason to not give an SOB, especially
> > > > considering that it's a strict improvement anyway. So:
> > > >
> > > > Signed-off-by: Patrick Steinhardt <ps@pks.im>
> > >=20
> > > I can change this to json_slot_idx before committing if Glenn
> > > does not object. Otherwise Reviewed-by: Daniel Kiper
> > > <daniel.kiper@oracle.com>
> >=20
> > Thanks Patrick for the sentiment.  Looking at the luks2 spec, it
> > says:
> >=20
> > "JSON  objects  must  have  their names  formatted  as  a  string
> > that represents  a  number  in  the  decimal  notation (unsigned
> > integer) =E2=80=93 for example =E2=80=9D0=E2=80=9D, =E2=80=9D1=E2=80=9D=
 and must contain attribute _type_.
> > According  to the _type_,  the  implementation  decides  how  to
> > handle  (or ignore) such an object.  This notation allows mapping
> > to LUKS1 API functions that use an integer as a reference to
> > keyslots objects."
> >=20
> > So here, the spec is calling that value a "name", and saying that it
> > must be a string of decimal digits.  Looking at the spec, the
> > "name" of the keyslot object does not need to correspond to the
> > index into the array of keyslot areas on disk.  However it does in
> > the canonical implementation for use with LUKS1 API functions which
> > require and integer, as suggested in the quote above.
> >=20
> > I'd say that these numbers are actually an id for the object of its
> > respective class.  In the cryptsetup implementation, the "id"
> > happens to correspond to the index into the binary key area array,
> > but that's needn't be the case. My preference would be to name it
> > "id" and second choice would be just "idx" (since its usually an
> > index into a physical array of key areas or virtual array of
> > segments and digests).
> >=20
> > I don't think the "json" part of the name is warranted, because it
> > really has nothing to do with json.  The "slot" part is really only
> > applicable to keyslots because digests and segments don't have an
> > equivalent slot aspect.  So I suggest we name the struct member
> > names to just "id" instead.  And where we just the index of the
> > name-value pair in the json associative array we use "json_idx" as
> > a suffix.  So this would mean changing the argument keyslot_idx in
> > luks2_get_keyslot() to keyslot_json_idx. Optionally the local
> > variable "i" in luks2_get_keyslot() and luks2_parse_segment() could
> > be renamed to "json_idx" as well (I don't care either way about
> > this though).
> >=20
> > Glenn
>=20
> Sounds sensible to me. Based on your reasoning, I'm happy with either
> "id" or "key". So we may just as well just keep it as-is, as you
> prefer.
>=20
> Patrick

On third thought, while I like "id" better because its really a generic
id, we use it as an index into the segments and keyslots bitfield of
the grub_luks2_digest_t struct. So I'm going to I'm going to choose idx
instead of id.  If the implementation changes and we choose to support
arbitrary object names we can change the member name to something more
generic.

Glenn

