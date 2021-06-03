Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1logkj-0003az-0H
	for mharc-grub-devel@gnu.org; Thu, 03 Jun 2021 02:22:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45146)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1logkg-0003ZR-Pd
 for grub-devel@gnu.org; Thu, 03 Jun 2021 02:22:46 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:58581 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1logke-0004u0-IE
 for grub-devel@gnu.org; Thu, 03 Jun 2021 02:22:46 -0400
Received: from [192.168.0.3] (ip5f5ae89c.dynamic.kabel-deutschland.de
 [95.90.232.156])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id E29E561E64755;
 Thu,  3 Jun 2021 08:22:30 +0200 (CEST)
Subject: Re: [PATCH 1/2] MAINTAINERS: Add MAINTAINERS file
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com, steve@einval.com,
 xnox@ubuntu.com, grub-devel@gnu.org
References: <20210601161359.20991-1-daniel.kiper@oracle.com>
 <20210601161359.20991-2-daniel.kiper@oracle.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <beaa522d-943b-a32e-6e20-0a3378db12fb@molgen.mpg.de>
Date: Thu, 3 Jun 2021 08:22:30 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.2
MIME-Version: 1.0
In-Reply-To: <20210601161359.20991-2-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -47
X-Spam_score: -4.8
X-Spam_bar: ----
X-Spam_report: (-4.8 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.613,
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
X-List-Received-Date: Thu, 03 Jun 2021 06:22:47 -0000

Dear Daniel,


Thank you for creating this

Am 01.06.21 um 18:13 schrieb Daniel Kiper:
> The MAINTAINERS file provides basic information about the GRUB project
> and its maintainers.
> 
> Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>   MAINTAINERS | 31 +++++++++++++++++++++++++++++++
>   1 file changed, 31 insertions(+)
>   create mode 100644 MAINTAINERS
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> new file mode 100644
> index 000000000..41fdf5a04
> --- /dev/null
> +++ b/MAINTAINERS
> @@ -0,0 +1,31 @@
> +List of current GRUB maintainers and some basic information about the project
> +=============================================================================

In my opinion the basic information should go into the file `README`.

> +
> +Here is the list of current GRUB maintainers:
> +  - Daniel Kiper <daniel.kiper@oracle.com> and <dkiper@net-space.pl>,
> +  - Alex Burmashev <alexander.burmashev@oracle.com>,
> +  - Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>.
> +

My personal preference would be to remove the , and dot/period from the 
items [4].

> Capitalization and punctuation are optional when using single words
> or phrases in bulleted form. If each bullet or numbered point is a
> complete sentence, capitalize the first word and end each sentence
> with proper ending punctuation. The rule of thumb is to be
> consistent.


> +The maintainers drive and overlook the GRUB development.
> +
> +The GRUB development happens on the grub-devel mailing list [1]. The latest
> +GRUB source code is available at Savannah git repository [2].
> +
> +Users can ask for help on the help-grub mailing list [3].
> +
> +

As written above, I’d put the two paragraphs above in the file `README`.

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
> +[2] http://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository

Why not the HTTPS URL?

> +[3] https://lists.gnu.org/mailman/listinfo/help-grub

Whatever you decide, you also might want to reference this file in the 
file `README` as other files are referenced there too.


Kind regards,

Paul


[4]: https://www.grammarbook.com/blog/colons/colons/

