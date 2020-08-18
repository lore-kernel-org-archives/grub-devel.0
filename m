Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k83AL-0001t9-Jn
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2020 11:04:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46706)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avemilia@protonmail.com>)
 id 1k83AI-0001lv-MX
 for grub-devel@gnu.org; Tue, 18 Aug 2020 11:04:43 -0400
Received: from mail1.protonmail.ch ([185.70.40.18]:11333)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avemilia@protonmail.com>)
 id 1k83AF-0006a4-Gf
 for grub-devel@gnu.org; Tue, 18 Aug 2020 11:04:42 -0400
Date: Tue, 18 Aug 2020 15:04:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail; t=1597763075;
 bh=y20Lc3H/HW785dhMfO0ORPZ8W0t6YvIQuGMVrhTnp/k=;
 h=Date:To:From:Reply-To:Subject:In-Reply-To:References:From;
 b=QEGY3Wq9VDTmEZ1MHzlXLeMps39e6HfxyzJBlceFo7quJFy62R8AP5caApF+vjw8I
 UIt1q8xBmA8zq1mzigLbQYkyhXr5Wh+ZRTngZcqiRT7dsGeSNZE2QL9NbTZlRGyBYr
 oR2gyt5WbS1sgt6k9toadrE7qRL2dQniRQ/z+WLQ=
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Ave Milia <avemilia@protonmail.com>
Reply-To: Ave Milia <avemilia@protonmail.com>
Subject: Re: [PATCH] Fix typo
Message-ID: <F8BMQ9-EfhLt4INgDfN_pz0rsGl-U7zadvhkgDCRvkYa4sPWyf41SsCYoMwZoB_Q1eFx2tWM4Xyg6wkSOAM_gVB-hsQLLxfPLeuBS50PYyA=@protonmail.com>
In-Reply-To: <20200817142046.ljf3oxoqfc7kstqb@tomti.i.net-space.pl>
References: <Gh9YCBRBHY6Lqb-pk_Ktnni2dclrLRqoAYqGtjwXi93F0E8vd380CBZHu0C81DN59WYn4kChKtXleG3uzMa90qXCtR1RIreA88qjmmhWN0k=@protonmail.com>
 <20200817142046.ljf3oxoqfc7kstqb@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.18;
 envelope-from=avemilia@protonmail.com; helo=mail1.protonmail.ch
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/18 11:04:35
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLYTO=1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 18 Aug 2020 15:04:43 -0000

On Monday, August 17, 2020 4:20 PM, Daniel Kiper <dkiper@net-space.pl> wrot=
e:

> On Mon, Aug 03, 2020 at 09:22:49PM +0000, Ave Milia via Grub-devel wrote:
>
> > grub-core/video/bochs.c | 2 +-
> > 1 file changed, 1 insertion(+), 1 deletion(-)
> > diff --git a/grub-core/video/bochs.c b/grub-core/video/bochs.c
> > index 3bcfa53a9..7a249eb21 100644
> > --- a/grub-core/video/bochs.c
> > +++ b/grub-core/video/bochs.c
> > @@ -274,7 +274,7 @@ grub_video_bochs_setup (unsigned int width, unsigne=
d int height,
> > " supported by bochs video");
> > if (depth =3D=3D 4)
> >
> > -   return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "4-bpp isn't cuppo=
rted");
> >
> > -   return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "4-bpp isn't suppo=
rted");
> >
> > bytes_per_pixel =3D (depth + 7) / 8;
> > if (depth =3D=3D 4)
>
> May I add "Signed-off-by: Ave Miliaavemilia@protonmail.com" to this patch=
?

Sure. I thought the change is too insignificant for this.

>
> If yes then: Reviewed-by: Daniel Kiperdaniel.kiper@oracle.com
>
> Daniel
>
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



