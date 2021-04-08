Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUTxS-0006VR-Fr
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 08:40:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46518)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUTxP-0006Uh-8V
 for grub-devel@gnu.org; Thu, 08 Apr 2021 08:40:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35791)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUTxN-00038i-J5
 for grub-devel@gnu.org; Thu, 08 Apr 2021 08:40:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58628 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2095877AbhDHMkK (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Apr 2021 14:40:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Apr 2021 14:40:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Miguel =?iso-8859-1?Q?=C1ngel?= Arruga Vivas 
	<rosen644835@gmail.com>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH 0/1] PRI* translation issues.
Message-ID: <20210408124006.c53jdut2xtcdtapd@tomti.i.net-space.pl>
References: <20210403133333.25955-1-rosen644835@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210403133333.25955-1-rosen644835@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 08 Apr 2021 12:40:23 -0000

Hey,

On Sat, Apr 03, 2021 at 03:33:32PM +0200, Miguel Ángel Arruga Vivas wrote:
> Hi,
>
> Daniel Kiper <dkiper@net-space.pl> writes:
> [...]
> > Thank you for the report!
>
> You're welcome! Sorry for the delay again, I've been a bit busy.

No problem.

> [...]
> > Could you send this patch using "git send-email"?
>
> I hope the updated patch works fine.

LGTM, so, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

> I have some doubts regarding this acryonym:
>
> > Could you add your SOB here?

Signed-off-by: Miguel Ángel Arruga Vivas <rosen644835@gmail.com>

I can add this for you before committing the patch.

> I added a description of the change there too instead of only making
> the reference to the manual, but certainly I don't know what SOB means

Great! Though I will tweak it a bit before committing.

> in this context, sorry. :-(

No worries.

> Regarding the patch:
>
> >> +		      char rel_info[17]; /* log16 (2^64) = 16, plus nul.  */
> >
> > Please add empty line here and s/nul/NUL/.
>
> I've added the empty line and modified the NUL as requested.
>
> >> +		      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> >> +					 N_("relocation 0x%s"
> >> +					    " is not implemented yet"),
> >> +					 rel_info);
> >
> > Please merge all these 3 lines into one, i.e:
> >   N_("relocation 0x%s" is not implemented yet"), rel_info);
>
> I wasn't quite sure about this, as the column count goes high on my
> Emacs, should I remove some indentation?  Perhaps three lines could be
> another compromise with N_ and rel_info on separate lines as the other
> code?

Yep.

> > Does this patch fix all PRI* translation issues?
>
> I think all PRI* issues facing up the user are covered; I grep'ed the
> code and they seem to be only used for internal messages.

Perfect!

> > When I get next version of patch from you I will rebuild and update pot file.
>
> Sorry again for the delay, and thank you very much for your support.

You are welcome!

Daniel

