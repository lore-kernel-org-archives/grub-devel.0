Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWeqg-0005RH-9J
	for mharc-grub-devel@gnu.org; Tue, 22 Mar 2022 09:46:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34194)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nWeqZ-0005Kl-4x
 for grub-devel@gnu.org; Tue, 22 Mar 2022 09:46:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36835)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nWeqV-0007tc-1M
 for grub-devel@gnu.org; Tue, 22 Mar 2022 09:46:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41828 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1958689AbiCVNqj (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 22 Mar 2022 14:46:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Mar 2022 14:46:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans de Goede <hdegoede@redhat.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Robbie Harwood <rharwood@redhat.com>, grub-devel@gnu.org
Subject: Re: [PATCH 0/2] EFI/menu: Do not print messages when autobooting
 with TIMEOUT_STYLE_HIDDEN
Message-ID: <20220322134636.33fxxttakkd47qn2@tomti.i.net-space.pl>
References: <20220128103033.74343-1-hdegoede@redhat.com>
 <817fe11d-9fce-33a2-d9bd-334039442802@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <817fe11d-9fce-33a2-d9bd-334039442802@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 22 Mar 2022 13:46:53 -0000

On Fri, Mar 04, 2022 at 11:36:30AM +0100, Hans de Goede wrote:
> Hi Daniel,
>
> On 1/28/22 11:30, Hans de Goede wrote:
> > Hi All,
> >
> > This series in essence is a renewed attempt to get grub to really
> > be truly hidden when autobooting with TIMEOUT_STYLE_HIDDEN.
> >
> > This is something which multiple big Linux distributions want,
> > this is a minimized version of my previous attempt from March 2018:
> > https://lists.gnu.org/archive/html/grub-devel/2018-03/msg00126.html
> > With some discussion about this patch in April 2018:
> > https://lists.gnu.org/archive/html/grub-devel/2018-04/msg00009.html
> >
> > The first patch silences the notify_booting() callback from
> > grub-core/normal/menu.c based on the timeout_style (1), as
> > suggested in the original discussion.
> >
> > After that there is just one message left, from grub-core/kern/main.c
> > which is printed before the config file loads. When timeout_style
> > is not set to hidden this will only show very briefly to then be
> > replaced by the menu / countdown; and with timeout_style=hidden
> > we actually want it to behave the same as any other grub messages
> > and have it hidden. The second patch makes this happen by just
> > disabling the logging of the message for EFI builds.
> >
> > This also fixes the message briefly flashing by (in an ugly manner
> > because of the "flash" part) when timeout_style!=hidden.
> >
> > Regards,
> >
> > Hans
> >
> >
> > 1) It is only silenced when autobooting with TIMEOUT_STYLE_HIDDEN
>
> What is the status of this series? It has been well over a month and both
> patches have received a Reviewed-by and no other comments:
>
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

