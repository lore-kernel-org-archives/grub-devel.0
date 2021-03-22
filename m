Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOPhk-0002Ys-3B
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 14:55:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39878)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1lOPhi-0002Wm-Ft
 for grub-devel@gnu.org; Mon, 22 Mar 2021 14:55:06 -0400
Received: from mail1.protonmail.ch ([185.70.40.18]:61634)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1lOPhe-0002mv-7p
 for grub-devel@gnu.org; Mon, 22 Mar 2021 14:55:06 -0400
Date: Mon, 22 Mar 2021 18:54:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail3; t=1616439296;
 bh=5iEEtX+ZRKyEesXWnhKmL2lULu3Xt1dwdnCRixiJdeE=;
 h=Date:To:From:Reply-To:Subject:In-Reply-To:References:From;
 b=EbueEMmEO5hpxGpRn/BhwFXAu+FAKR48RFU7NExrF2C4SZDa7Kc3zXcgDnWc3tl+s
 avzGfd7mlBS1x8QTu7i+/e/CtY1RALIQC6Cbu86UfL+SE2T2RcRVFntlKKyURNZ3HN
 9BpalwgYTMCyNh41OVTfDfDO0ikl3tddLwW2gr48iYPe20B+V0TYQfnOWbKevm5DdQ
 zS1RE8di947YJlNXcfoZHHQU2oRsO1y3QuhEX6tjkFVT/TDNdFrHJK2I8xg12JQVOM
 NzXvpbUGmjW7nYr0GKNeei2OajmiQnIfBDOAb7Ceb/rPJbWUvsNFIM3FY58Rab2Mji
 hAVJIusFKMc9Q==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maksim Fomin <maxim@fomin.one>
Reply-To: Maksim Fomin <maxim@fomin.one>
Subject: [PATCH] cryptodisk: Allows UUIDs to be compared in a dash-insensitive
 manner
Message-ID: <qwtWCP2jdRAxYbzS6-DriM4Es16dJlM8TQVZIiB8IgoUyMYSkbhtJ_73DqsbsIbzekSyc7TNVjR7QyStAb8lqvjZHNDNuwWw-sld2bYQSGs=@fomin.one>
In-Reply-To: <20210321183606.1829782-1-development@efficientek.com>
References: <20210321183606.1829782-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.18; envelope-from=maxim@fomin.one;
 helo=mail1.protonmail.ch
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Mon, 22 Mar 2021 18:55:06 -0000

=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90 Original Me=
ssage =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90
On Sunday, March 21, 2021 6:36 PM, Glenn Washburn <development@efficientek.=
com> wrote:

> A user can now specify UUID strings with dashes, instead of having to rem=
ove
> dashes. This is backwards-compatability preserving and also fixes a sourc=
e
> of user confusion over the inconsistency with how UUIDs are specified
> between file system UUIDs and cryptomount UUIDs. Since cryptsetup, the
> reference implementation for LUKS, displays and generates UUIDs with dash=
es
> there has been additional confusion when using the UUID strings from
> cryptsetup as exact input into GRUB does not find the expected cryptodisk=
.
>
> A new function grub_uuidcasecmp is added that is general enough to be use=
d
> other places where UUIDs are being compared.
>
> Signed-off-by: Glenn Washburn development@efficientek.com
>
> I have another version of grub_uuidcasecmp which is more efficient by not
> copying the UUID bytes to another buffer to strip out the dashes. This al=
so
> implies that it does not require null-terminated strings as inputs becaus=
e
> one can use the n parameter to prevent access beyond length of array.
>
> However, I'm not sure we're so memory constrained that the added complexi=
ty
> is worth it here, so I've chosen to submit this simpler version. If that
> assumption isn't valid, I can submit the more complex version. This curre=
nt
> version uses two extra buffer copies, one to copy the UUID out of the LUK=
S
> header to ensure the string is null-terminated (unnecessary in geli), as
> this version of grub_uuidcasecmp expects, and another in grub_uuidcasecmp
> to strip out dashes so that grub_strncasecmp can be called.
>
> Another benefit of this is that the complexity of UUID processing is move=
d
> into one place as opposed to each cryptodisk module potentially having th=
at
> complexity (eg. current code duplication in LUKS1 and LUKS2 modules).
>
> Glenn
>
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Thanks! Does it mean when this patch (or alternative) is accepted, this out=
-of-tree patch (https://grub.johnlane.ie/assets/0005-Cryptomount-support-fo=
r-hyphens-in-UUID.patch) becomes redundant? I maintain an updated copy of t=
his patch in one of linux distributions.

Best regards,
Maxim Fomin

