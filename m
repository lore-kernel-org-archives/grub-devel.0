Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFzM7-0007Fu-T9
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2020 08:37:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49956)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kFzM5-0007E9-97
 for grub-devel@gnu.org; Wed, 09 Sep 2020 08:37:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37400)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kFzM3-0007FW-66
 for grub-devel@gnu.org; Wed, 09 Sep 2020 08:37:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44936 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1965275AbgIILv0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Sep 2020 13:51:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Sep 2020 13:51:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Florian La Roche via Grub-devel <grub-devel@gnu.org>
Cc: Florian La Roche <florian.laroche@googlemail.com>,
 Florian La Roche <Florian.LaRoche@gmail.com>
Subject: Re: [PATCH] remove unneccessary trailing semicolon
Message-ID: <20200909115123.kg6ejz7nncn4culo@tomti.i.net-space.pl>
References: <20200901051122.3588360-1-Florian.LaRoche@gmail.com>
 <20200901051159.3588746-1-Florian.LaRoche@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200901051159.3588746-1-Florian.LaRoche@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/09 08:37:32
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Wed, 09 Sep 2020 12:37:41 -0000

Hi Florian,

Your patch is missing
  Signed-off-by: Florian La Roche <Florian.LaRoche@gmail.com>

If you are OK with me adding it for you I will take this patch.

On Tue, Sep 01, 2020 at 07:11:59AM +0200, Florian La Roche via Grub-devel wrote:
> ---
>  util/grub.d/41_custom.in | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/util/grub.d/41_custom.in b/util/grub.d/41_custom.in
> index fcc21a987..a08363da1 100644
> --- a/util/grub.d/41_custom.in
> +++ b/util/grub.d/41_custom.in
> @@ -3,7 +3,7 @@ cat <<EOF
>  if [ -f  \${config_directory}/custom.cfg ]; then
>    source \${config_directory}/custom.cfg
>  elif [ -z "\${config_directory}" -a -f  \$prefix/custom.cfg ]; then
> -  source \$prefix/custom.cfg;
> +  source \$prefix/custom.cfg
>  fi
>  EOF

Daniel

