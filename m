Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqLKa-0003Kf-9p
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2021 15:54:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34340)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lqLKX-0003Gy-Mo
 for grub-devel@gnu.org; Mon, 07 Jun 2021 15:54:37 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:47539 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lqLKV-00071l-FL
 for grub-devel@gnu.org; Mon, 07 Jun 2021 15:54:37 -0400
Received: from [192.168.0.3] (ip5f5aef0c.dynamic.kabel-deutschland.de
 [95.90.239.12])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 2479161E6476C;
 Mon,  7 Jun 2021 21:54:23 +0200 (CEST)
Subject: Re: [PATCH v2 1/2] MAINTAINERS: Add MAINTAINERS file
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com, steve@einval.com,
 xnox@ubuntu.com, grub-devel@gnu.org
References: <20210607180734.32217-1-daniel.kiper@oracle.com>
 <20210607180734.32217-2-daniel.kiper@oracle.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <23ebc93c-6589-5411-6bd2-1050d481be8d@molgen.mpg.de>
Date: Mon, 7 Jun 2021 21:54:22 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <20210607180734.32217-2-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 07 Jun 2021 19:54:37 -0000

Dear Daniel,


Am 07.06.21 um 20:07 schrieb Daniel Kiper:
> The MAINTAINERS file provides basic information about the GRUB project
> and its maintainers.
> 
> Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> v2 - suggestions/fixes:
>     - mention the MAINTAINERS file in the README file
>       (suggested by Paul Menzel),
>     - s/http/https/
>       (suggested by Paul Menzel).
> ---
>   MAINTAINERS | 31 +++++++++++++++++++++++++++++++
>   README      |  2 ++
>   2 files changed, 33 insertions(+)
>   create mode 100644 MAINTAINERS
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> new file mode 100644
> index 000000000..9eff2b8ab
> --- /dev/null
> +++ b/MAINTAINERS
> @@ -0,0 +1,31 @@
> +List of current GRUB maintainers and some basic information about the project
> +=============================================================================
> +
> +Here is the list of current GRUB maintainers:
> +  - Daniel Kiper <daniel.kiper@oracle.com> and <dkiper@net-space.pl>,
> +  - Alex Burmashev <alexander.burmashev@oracle.com>,
> +  - Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>.
> +
> +The maintainers drive and overlook the GRUB development.
> +
> +The GRUB development happens on the grub-devel mailing list [1]. The latest
> +GRUB source code is available at Savannah git repository [2].
> +
> +Users can ask for help on the help-grub mailing list [3].
> +
> +
> +List of past GRUB maintainers and people who strongly contributed to the project
> +================================================================================
> +
> +Here is the list, sorted alphabetically, of past GRUB maintainers and people who
> +strongly contributed to the project:
> +  - Andrei Borzenkov,
> +  - Bryan Ford,
> +  - Erich Stefan Boleyn,
> +  - Gordon Matzigkeit,
> +  - Yoshinori K. Okuji.
> +
> +
> +[1] https://lists.gnu.org/mailman/listinfo/grub-devel
> +[2] https://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository
> +[3] https://lists.gnu.org/mailman/listinfo/help-grub
> diff --git a/README b/README
> index 685b01657..b1aa79723 100644
> --- a/README
> +++ b/README
> @@ -7,6 +7,8 @@ See the file NEWS for a description of recent changes to GRUB 2.
>   See the file INSTALL for instructions on how to build and install the
>   GRUB 2 data and program files.
>   
> +See the file MAINTAINERS for information about the GRUB maintainers, etc.
> +

I still think, it’s a little confusing to have the information about the 
list and the source code URL in the file `MAINTAINERS`.

>   Please visit the official web page of GRUB 2, for more information.
>   The URL is <http://www.gnu.org/software/grub/grub.html>.
>   

Otherwise this looks good.


Kind regards,

Paul

