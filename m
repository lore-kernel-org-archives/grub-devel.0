Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmUH5-0002Um-9n
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 23:06:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47734)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUH3-0002UU-P6
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:06:49 -0500
Received: from mail-oi1-x243.google.com ([2607:f8b0:4864:20::243]:40176)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUH2-0005TJ-4X
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:06:49 -0500
Received: by mail-oi1-x243.google.com with SMTP id p126so18070683oif.7
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 20:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=NobUweJ6D4DVzf+U7Q6++SPWsiesax9NVNv8tW/UpZg=;
 b=ZO3ChpvCm8YmmmJZ6KM/rRZxBC5IrL/+Spgt8wMvr2S1ZIEwZP5DzziuxsQbuCNanr
 /jlCAzqBTbSMRTjwixGMqKjj+zoqsY/mh9jMyqFyvJgb99eZ+njjuwxpe6pGO9pmweWe
 DcS0Bia2sl5OiSrLWYOFP0GQaSDShr8rIVxSDEVW/SPsGBfmFOves72lEzbbijuZg7Vy
 ZMaB3I8bLSNaUk0fYOL6nsjmCjO8gH16g8nJvJDXFBycbpT9oMWChhc1Y0bWOuc5cSLo
 2u6eeIAUZWlllOy8zkHoQdedzPOh1p6hqduKY652n/DpSgU/R8RfJ1Baeu2Up1fLKkCF
 MbbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=NobUweJ6D4DVzf+U7Q6++SPWsiesax9NVNv8tW/UpZg=;
 b=eNShlOi+ezaDwvNDzFY0Sx4vmFiGc9gT4vExBDHcQdjriwkHN9/e7WvEJRag5tY8tV
 fspcpbeLWLZy5r1+93XDZwFVzVGYyYhngdKFwipIVg2SXMKr1wFW3PYGse78RfiFXxg+
 GJyMQfj+HfG+qQt7uMUAvPnB0NRDFzw2feR7Yty11bcTsAT/Yuoi0BgQR/oFLOaJbJuZ
 MsPiXVa62iovlnZEcgB2k/3aN2abnTmf0lBAIOFToHKAdJJGx8spnzuEiWazH/nlIxjY
 S2h3nlCbW6/idytT0ob3ziBjeVqzDOSoQQH0oguItdwLVN8ctegPn6xmO5qUE0QWVDTF
 e3rw==
X-Gm-Message-State: AOAM532PwRjhMiwHS0vCSmc5zaAA32/EB7nXKMIbjHu8IixWlSFFC3E2
 35LIPh9CJduBPouEhxFJ7SZ5TnrefvsqTQ==
X-Google-Smtp-Source: ABdhPJw6J3Wx94JpPVsBT4IQ4v9+xPqnJ9qyNjqi0bKj4KqjKHpnKPYpNxQKDvGAeiWfsACabPeccw==
X-Received: by 2002:aca:62c2:: with SMTP id w185mr1443805oib.20.1607400406907; 
 Mon, 07 Dec 2020 20:06:46 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id k10sm3145213otn.71.2020.12.07.20.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2020 20:06:46 -0800 (PST)
Date: Mon, 7 Dec 2020 22:06:44 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org
Subject: Re: [PATCH v7 05/17] luks2: Add json_slot_key member to struct
 grub_luks2_keyslot/segment/digest
Message-ID: <20201207220644.49eebe57@crass-HP-ZBook-15-G2>
In-Reply-To: <20201207200239.dbxxfgaed74tiguc@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <35f47644cdc76e65a5d51a625c4a790fc10b437c.1607098915.git.development@efficientek.com>
 <X8zcopHTv7CIzLGU@ncase>
 <20201207200239.dbxxfgaed74tiguc@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::243;
 envelope-from=development@efficientek.com; helo=mail-oi1-x243.google.com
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
X-List-Received-Date: Tue, 08 Dec 2020 04:06:50 -0000

On Mon, 7 Dec 2020 21:02:39 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sun, Dec 06, 2020 at 02:29:06PM +0100, Patrick Steinhardt wrote:
> > On Fri, Dec 04, 2020 at 10:43:34AM -0600, Glenn Washburn wrote:
> > > This allows code using these structs to know the named key
> > > associated with these json data structures. In the future we can
> > > use these to provide better error messages to the user.
> > >
> > > Get rid of idx variable in luks2_get_keyslot() which was
> > > overloaded to be used for both keyslot and segment slot keys.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> >
> > Personally, I'd have named them `json_slot_idx`. But you've already
> > done so much work on improving the code that I don't want this to
> > be the reason to not give an SOB, especially considering that it's
> > a strict improvement anyway. So:
> >
> > Signed-off-by: Patrick Steinhardt <ps@pks.im>
>=20
> I can change this to json_slot_idx before committing if Glenn does not
> object. Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thanks Patrick for the sentiment.  Looking at the luks2 spec, it says:

"JSON  objects  must  have  their names  formatted  as  a  string  that
represents  a  number  in  the  decimal  notation (unsigned integer) =E2=80=
=93
for example =E2=80=9D0=E2=80=9D, =E2=80=9D1=E2=80=9D and must contain attri=
bute _type_. According  to
the _type_,  the  implementation  decides  how  to  handle  (or
ignore) such an object.  This notation allows mapping to LUKS1 API
functions that use an integer as a reference to keyslots objects."

So here, the spec is calling that value a "name", and saying that it
must be a string of decimal digits.  Looking at the spec, the "name" of
the keyslot object does not need to correspond to the index into the
array of keyslot areas on disk.  However it does in the canonical
implementation for use with LUKS1 API functions which require and
integer, as suggested in the quote above.

I'd say that these numbers are actually an id for the object of its
respective class.  In the cryptsetup implementation, the "id" happens
to correspond to the index into the binary key area array, but that's
needn't be the case. My preference would be to name it "id" and second
choice would be just "idx" (since its usually an index into a physical
array of key areas or virtual array of segments and digests).

I don't think the "json" part of the name is warranted, because it
really has nothing to do with json.  The "slot" part is really only
applicable to keyslots because digests and segments don't have an
equivalent slot aspect.  So I suggest we name the struct member names
to just "id" instead.  And where we just the index of the name-value
pair in the json associative array we use "json_idx" as a suffix.  So
this would mean changing the argument keyslot_idx in
luks2_get_keyslot() to keyslot_json_idx. Optionally the local variable
"i" in luks2_get_keyslot() and luks2_parse_segment() could be renamed
to "json_idx" as well (I don't care either way about this though).

Glenn

