Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVCuQ-00045r-DK
	for mharc-grub-devel@gnu.org; Mon, 15 Feb 2016 01:45:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVCuO-00045k-DM
	for grub-devel@gnu.org; Mon, 15 Feb 2016 01:45:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVCuN-0006oA-3l
	for grub-devel@gnu.org; Mon, 15 Feb 2016 01:45:20 -0500
Received: from mail-io0-x232.google.com ([2607:f8b0:4001:c06::232]:32831)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVCuM-0006nv-Tw
	for grub-devel@gnu.org; Mon, 15 Feb 2016 01:45:19 -0500
Received: by mail-io0-x232.google.com with SMTP id z135so79833306iof.0
	for <grub-devel@gnu.org>; Sun, 14 Feb 2016 22:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=cncAJohQCPRD2Rsna4qel0GHf/rHOZUzwci753qJgYc=;
	b=mCoJ89uU+nybNIhwvWOiAE0mh/+jnRZoc60+E4IwLEEr+YkBAfzDCKd30uESR12H/4
	ks6h01/ROGKbYdV5Yc6/lu7BerFcb4JnjWdaFGS/fuC990tu9CCV/NuF4r5VWCcDKYp0
	rFTjhis2LzWrBq0uyvBTUPfOMuSOYkaCRBL3h+zmrcjrOgSZAasxBlbdXwmw2l4y3s47
	LCUMZRyZdOuUtbeBtsjcBLY7E0svBImfofDAiwe1Iid0eAyF27IHmgjBuQJKE3YKghTB
	LMxhl8KMuYQ7L/OER7OIFW4c/HUb7KKVLFc70QqyiKP29IeSPnM90v1Nxx4RsLBpG2l1
	0Z/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=cncAJohQCPRD2Rsna4qel0GHf/rHOZUzwci753qJgYc=;
	b=bg5bvFzivGokY3rE+jBDzU9xkJkAervuoG2HqJisuepRrUwThC/UY5iIzOyxifQ3p7
	MUzh02cVvZ/4UEVjpQd9cNVoQ1IH3ZE/gRiQvSM4HyKiRi0cnFn8e8akMlL7nW6/ajrz
	hcYKMeuueCzmAl/gHmVXqAGt+6la6Jg4LIautg8nz9fBuPcbVtxAhi+/PGGKRunZtiLe
	De69DSFVhhSHKN+QpF+UUZBWfO0mHMfHraf7qUsYwkdFn8+F8uDFpWZ3whNFP6AEH8qk
	Inhn/oivTVKTT1TnSrbqow4BVZXT+gQneIH2YYz9JLNtO2BdCCJ7GhOjHjwdKQT4v4Rp
	i0LA==
X-Gm-Message-State: AG10YOT2kDjAZhMjJrxtlAyNTDyNRsfvcrRzZ2ZEpMUw2TrKYP/yvQNmdaX7heKuHdlOhkmsRY3cvdAzHSx0xQ==
MIME-Version: 1.0
X-Received: by 10.107.159.7 with SMTP id i7mr14570039ioe.29.1455518718353;
	Sun, 14 Feb 2016 22:45:18 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Sun, 14 Feb 2016 22:45:18 -0800 (PST)
In-Reply-To: <1455139268-3241273-11-git-send-email-jbacik@fb.com>
References: <1455139268-3241273-1-git-send-email-jbacik@fb.com>
	<1455139268-3241273-11-git-send-email-jbacik@fb.com>
Date: Mon, 15 Feb 2016 09:45:18 +0300
Message-ID: <CAA91j0UrcunWzLFEAE3XhQ_wYu+W3_W98u9OduyKtFj4eF3iLg@mail.gmail.com>
Subject: Re: [PATCH 10/14] dns: poll card between each dns request
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::232
Cc: Josef Bacik <jbacik@fb.com>, Kernel Team <kernel-team@fb.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 15 Feb 2016 06:45:21 -0000

On Thu, Feb 11, 2016 at 12:21 AM, Josef Bacik <jbacik@fb.com> wrote:
> If we have dns servers that we prefer to get AAAA records from we'll send a
> packet and immediately check data.naddresses to see if we got a response.  If we
> didn't we'll then send a request for an A record, and _then_ we'll poll the
> card.  So if the DNS server doesn't respond between us sending the packet and
> checking data.naddresses we'll send a request for the A record and then poll the
> card.  Instead we need to make sure we poll after we issue each request to make
> sure we give the server enough time to respond to our initial request.
>
> Signed-off-by: Josef Bacik <jbacik@fb.com>
> ---
>  grub-core/net/dns.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
> index 82a3307..86e609b 100644
> --- a/grub-core/net/dns.c
> +++ b/grub-core/net/dns.c
> @@ -587,12 +587,12 @@ grub_net_dns_lookup (const char *name,
>                    grub_errno = GRUB_ERR_NONE;
>                    err = err2;
>                  }
> +             grub_net_poll_cards (200, &data.stop);

One consideration is that it will increase timeouts in case of
non-responsive servers, as now they are processed sequentially.

But more importantly, this is still hit and miss - we rely on delivery
order which is non-deterministic. We really need to ask for all and
filter on receiving side. Two possible implementations are

1. Keep track of IPv4 and IPv6 answers separately; if non-preferred
answer is received, continue to wait for preferred one until timeout.

2. Queries for both A and AAAA in the same packet and filter out answers.

The 2 looks better. It avoids extra timeouts (at least if we assume
that all DNS servers are equally authoritative) because as soon as we
get any response we can stop polling.

This will also indirectly fix another reported issue as we now can
ignore any duplicate packet.

Would you consider implementing it?

>                if (*data.naddresses)
>                  goto out;
>              }
>            while (t == 1);
>         }
> -      grub_net_poll_cards (200, &data.stop);
>      }
>   out:
>    grub_free (data.name);
> --
> 1.8.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

