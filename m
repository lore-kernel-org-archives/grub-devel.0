Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYqxT-0005LV-7a
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 10:02:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51244)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lYqxR-0005Kf-Lm
 for grub-devel@gnu.org; Tue, 20 Apr 2021 10:02:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51078)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lYqxG-0005h5-EQ
 for grub-devel@gnu.org; Tue, 20 Apr 2021 10:02:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48380 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2098499AbhDTOCL (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 20 Apr 2021 16:02:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 20 Apr 2021 16:02:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Miguel =?iso-8859-1?Q?=C1ngel?= Arruga Vivas 
	<rosen644835@gmail.com>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH 0/1] PRI* translation issues.
Message-ID: <20210420140209.tza76hce3k2p6odn@tomti.i.net-space.pl>
References: <20210403133333.25955-1-rosen644835@gmail.com>
 <20210408124006.c53jdut2xtcdtapd@tomti.i.net-space.pl>
 <87im4nzzy9.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87im4nzzy9.fsf@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Tue, 20 Apr 2021 14:02:29 -0000

Hey Miguel,

On Thu, Apr 15, 2021 at 10:58:38AM +0200, Miguel Ángel Arruga Vivas wrote:
> Hi,
>
> Daniel Kiper <dkiper@net-space.pl> writes:
>
> [...]
> > Signed-off-by: Miguel Ángel Arruga Vivas <rosen644835@gmail.com>
> >
> > I can add this for you before committing the patch.
>
> That'd be great, thank you.
>
> >> I added a description of the change there too instead of only making
> >> the reference to the manual, but certainly I don't know what SOB means
> >
> > Great! Though I will tweak it a bit before committing.
>
> Thanks again. I'm not a great writer even on my mother tongue, any
> improvement is always welcome.
>
> [...]
> >> I wasn't quite sure about this, as the column count goes high on my
> >> Emacs, should I remove some indentation?  Perhaps three lines could be
> >> another compromise with N_ and rel_info on separate lines as the other
> >> code?
> >
> > Yep.
>
> Which one of the three options do you mean? In any case, it goes without
> saying that I'm thankful to any tweak performed before pushing the patch
> to the working branch.

Here [1] is your updated patch. I have checked the translation file once
again and spotted one more issue. I fixed it in this [2] patch. I will merge
it when I get a review. Then I will rebuild and repost translation file.

Daniel

[1] http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=837fe48deb89b31710904de4e9c7dda258490e1c
[2] https://lists.gnu.org/archive/html/grub-devel/2021-04/msg00049.html

