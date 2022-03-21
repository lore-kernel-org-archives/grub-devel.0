Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWMhB-0001Cn-Gz
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 14:23:57 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33386)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chkimes@github.com>)
 id 1nWMhA-00017G-GA
 for grub-devel@gnu.org; Mon, 21 Mar 2022 14:23:56 -0400
Received: from [2a00:1450:4864:20::229] (port=45778
 helo=mail-lj1-x229.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chkimes@github.com>)
 id 1nWMh8-0006dT-5A
 for grub-devel@gnu.org; Mon, 21 Mar 2022 14:23:55 -0400
Received: by mail-lj1-x229.google.com with SMTP id q14so7763681ljc.12
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 11:23:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=github.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=omg65jqk95P7fjtgQ213rG15ihKJxu697rt7E2aFn0A=;
 b=RdXwqo6MSs0As8zxmfUXsB+80McI2p+7qhBaYrEroSj+KW+LbGrpyj35Nd4dCKp97P
 BGXQvcQLSmEOknkB5LZr2Bvt9LbGKpxy5h/BraLFMb9Jtr98w7/QT4bbyf2qZTPrZSMI
 gIIcgNO22spAqL1ATh7GkWoG+qOLn0udhxxy0sXWg4MQ3K+e2ey1i0GgCpHR72VxGWZZ
 9aXpxnbMcD24ZGf0cxZyqSFeVcFS+zCY/xv2Bv522LGss1OHTO9ALtBfkdO5GgX28JRn
 uFVggSABFe9ly6FVGDxIqljYcIKXZiOpkivBofl04Zxj/yQuwlzkeYZyNwKH8PFmMbNY
 FyDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=omg65jqk95P7fjtgQ213rG15ihKJxu697rt7E2aFn0A=;
 b=NTy0tDg+2hDNe7xOufdooe3jnfglICUQNO2hzzCWviB2QGVCvVMOVYxP2FPdrLhtkM
 MpbD/mbDZiqiEbfY2RGJpXI89lgFXddFf0P2AHqA0pmuyWJiKxFpXQyzw7wDzCG6iBYn
 GsxEKcJLlDRq9XQ6qEe5qnYW5egBaW+lVLSE77voT713nvYoS1P2NUCUZ766lrqGfRGy
 4CMPeHQUjPkPQZ9aof9ujRe1eyHO7R6j2kawkwbB/AFVGole8RjZiBgIqL8QBq8KtPKO
 YeHi2CFi1q3O30ZTEWst/DmmJa5s8QpwOd9NPw7Wbyp5LfdfQmwvBFjOqzUNFm2TIkfM
 /2gQ==
X-Gm-Message-State: AOAM533d1kkH3ZoF/JUoX8eiAJ5i5AQ4TaKzE/OGW/uYbpJ/XQ+RI6CI
 hGoYjun7QtQ310c0CSRLiAAOMEXZ613+D+eHoGKEIw==
X-Google-Smtp-Source: ABdhPJxeV6ZRK2rT3IVOy6mRwJFJfHWmi7E115GoaOfPn19FgkJYwx4eRrEYAj9Az6zXO9jNEvcSTzkygpw/jt7+oq4=
X-Received: by 2002:a2e:86c5:0:b0:248:a9d:7ede with SMTP id
 n5-20020a2e86c5000000b002480a9d7edemr16311705ljj.412.1647887030298; Mon, 21
 Mar 2022 11:23:50 -0700 (PDT)
MIME-Version: 1.0
References: <20220305034636.316835-1-chkimes@github.com>
 <20220305034636.316835-2-chkimes@github.com>
 <20220317230343.a3pt6iucksf5cz3e@tomti.i.net-space.pl>
In-Reply-To: <20220317230343.a3pt6iucksf5cz3e@tomti.i.net-space.pl>
From: Chad Kimes <chkimes@github.com>
Date: Mon, 21 Mar 2022 14:23:38 -0400
Message-ID: <CABTKjsyVgDcZop-obG10VXB17pHD9pPJH41SouhyoAkCXpLFYA@mail.gmail.com>
Subject: Re: [PATCH 2/2] Add net_set_vlan command
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::229
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=chkimes@github.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 21 Mar 2022 18:23:56 -0000

Thanks for the review! I'll re-submit this and the other patch series shortly.

On Thu, Mar 17, 2022 at 7:03 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Mar 04, 2022 at 10:46:36PM -0500, Chad Kimes via Grub-devel wrote:
> > Previously there was no way to set the 802.1Q VLAN identifier, despite
> > support for vlantag in the net module. The only location vlantag was
> > being populated was from PXE boot and only for Open Firmware hardware.
> > This commit allows users to manually configure VLAN information for any
> > interface.
> >
> > Example usage:
> >   grub> net_ls_addr
> >   efinet1 00:11:22:33:44:55 192.168.0.100
> >   grub> net_set_vlan efinet1 100
> >   grub> net_ls_addr
> >   efinet1 00:11:22:33:44:55 192.168.0.100 vlan100
> >   grub> net_set_vlan efinet1 0
> >   efinet1 00:11:22:33:44:55 192.168.0.100
>
> The same comment as for the patch #1.
>
> > Signed-off-by: Chad Kimes <chkimes@github.com>
> > ---
> >  docs/grub.texi      |  9 +++++++++
> >  grub-core/net/net.c | 34 +++++++++++++++++++++++++++++++++-
> >  2 files changed, 42 insertions(+), 1 deletion(-)
> >
> > diff --git a/docs/grub.texi b/docs/grub.texi
> > index caba8befb..5758ec285 100644
> > --- a/docs/grub.texi
> > +++ b/docs/grub.texi
> > @@ -5553,6 +5553,7 @@ This command is only available on AArch64 systems.
> >  * net_ls_cards::                List network cards
> >  * net_ls_dns::                  List DNS servers
> >  * net_ls_routes::               List routing entries
> > +* net_set_vlan::                Set vlan id on an interface
> >  * net_nslookup::                Perform a DNS lookup
> >  @end menu
> >
> > @@ -5721,6 +5722,14 @@ List routing entries.
> >  @end deffn
> >
> >
> > +@node net_set_vlan
> > +@subsection net_set_vlan
> > +
> > +@deffn Command net_set_vlan @var{interface} @var{vlanid}
> > +Set the 802.1Q VLAN identifier on @var{interface} to @var{vlanid}.
> > +@end deffn
>
> May I ask you to add an example here?
>
> >  @node net_nslookup
> >  @subsection net_nslookup
> >
> > diff --git a/grub-core/net/net.c b/grub-core/net/net.c
> > index 33e35d5b5..f2acd2ecf 100644
> > --- a/grub-core/net/net.c
> > +++ b/grub-core/net/net.c
> > @@ -1176,6 +1176,35 @@ grub_cmd_addroute (struct grub_command *cmd __attribute__ ((unused)),
> >      }
> >  }
> >
> > +static grub_err_t
> > +grub_cmd_setvlan (struct grub_command *cmd __attribute__ ((unused)),
> > +               int argc, char **args)
> > +{
> > +  if (argc < 2)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected"));
> > +
> > +  const char *vlanptr = args[1];
>
> Please declare all variables at the beginning of the function.
>
> > +  unsigned long vlantag;
> > +  vlantag = grub_strtoul (vlanptr, &vlanptr, 10);
> > +
> > +  if (vlantag > 4094)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid vlan id"));
>
> This check is bogus. Please take a look at commit ac8a37dda (net/http:
> Allow use of non-standard TCP/IP ports) how it should be done properly.
>
> > +  struct grub_net_network_level_interface *inter;
>
> Please move this to the beginning of the function.
>
> > +  FOR_NET_NETWORK_LEVEL_INTERFACES (inter)
> > +    {
> > +      if (grub_strcmp (inter->name, args[0]) != 0)
> > +     continue;
> > +
> > +      inter->vlantag = vlantag;
> > +      return GRUB_ERR_NONE;
> > +    }
> > +
> > +  return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +                     N_("network interface not found"));
> > +}
> > +
> >  static void
> >  print_net_address (const grub_net_network_level_netaddress_t *target)
> >  {
> > @@ -1892,7 +1921,7 @@ static struct grub_preboot *fini_hnd;
> >
> >  static grub_command_t cmd_addaddr, cmd_deladdr, cmd_addroute, cmd_delroute;
> >  static grub_command_t cmd_lsroutes, cmd_lscards;
> > -static grub_command_t cmd_lsaddr, cmd_slaac;
> > +static grub_command_t cmd_lsaddr, cmd_slaac, cmd_setvlan;
> >
> >  GRUB_MOD_INIT(net)
> >  {
> > @@ -1935,6 +1964,9 @@ GRUB_MOD_INIT(net)
> >                                      "", N_("list network cards"));
> >    cmd_lsaddr = grub_register_command ("net_ls_addr", grub_cmd_listaddrs,
> >                                      "", N_("list network addresses"));
> > +  cmd_setvlan = grub_register_command ("net_set_vlan", grub_cmd_setvlan,
> > +                                    N_("SHORTNAME VLANID"),
>
> Why do we need that if other commands have empty string here?

The format is following the other net commands above this that modify data
instead of just list data. For example:

  cmd_addroute = grub_register_command ("net_add_route", grub_cmd_addroute,
                                        /* TRANSLATORS: "gw" is a keyword.  */
                                        N_("SHORTNAME NET [INTERFACE|
gw GATEWAY]"),
                                        N_("Add a network route."));
  cmd_delroute = grub_register_command ("net_del_route", grub_cmd_delroute,
                                        N_("SHORTNAME"),
                                        N_("Delete a network route."));

I'll move the new command after these lines and before the ls commands so that
it's more clear.

>
> > +                                    N_("Set an interace's vlan id."));
>
> Please be consistent with earlier grub_register_command() calls and
> start sentence with lower case and drop full stop at the end of it.

Same as above.

>
> Daniel

