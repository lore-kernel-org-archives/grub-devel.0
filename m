Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1logt2-0006f2-W7
	for mharc-grub-devel@gnu.org; Thu, 03 Jun 2021 02:31:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46848)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1logt0-0006er-LJ
 for grub-devel@gnu.org; Thu, 03 Jun 2021 02:31:22 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:40781 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1logsy-0002Ge-6r
 for grub-devel@gnu.org; Thu, 03 Jun 2021 02:31:22 -0400
Received: from [192.168.0.3] (ip5f5ae89c.dynamic.kabel-deutschland.de
 [95.90.232.156])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 3477361E64760;
 Thu,  3 Jun 2021 08:31:16 +0200 (CEST)
Subject: Re: [PATCH 2/2] SECURITY: Add SECURITY file
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com, steve@einval.com,
 xnox@ubuntu.com, grub-devel@gnu.org
References: <20210601161359.20991-1-daniel.kiper@oracle.com>
 <20210601161359.20991-3-daniel.kiper@oracle.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <6dac598b-4ae6-eae2-2df5-966812333927@molgen.mpg.de>
Date: Thu, 3 Jun 2021 08:31:15 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.2
MIME-Version: 1.0
In-Reply-To: <20210601161359.20991-3-daniel.kiper@oracle.com>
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
X-List-Received-Date: Thu, 03 Jun 2021 06:31:22 -0000

Dear Daniel,


Am 01.06.21 um 18:13 schrieb Daniel Kiper:
> The SECURITY file describes the GRUB project security policy.
> 
> It is based on https://github.com/wireapp/wire/blob/master/SECURITY.md
> 
> Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>   MAINTAINERS |  3 +++
>   SECURITY    | 61 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 64 insertions(+)
>   create mode 100644 SECURITY
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 41fdf5a04..3d5d1ae97 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8,6 +8,9 @@ Here is the list of current GRUB maintainers:
>   
>   The maintainers drive and overlook the GRUB development.
>   
> +If you found a security vulnerability in the GRUB please check the SECURITY file to
> +get more information how to properly report this kind of bugs to the maintainers.
> +

I’d put this into the file `README`.

>   The GRUB development happens on the grub-devel mailing list [1]. The latest
>   GRUB source code is available at Savannah git repository [2].
>   
> diff --git a/SECURITY b/SECURITY
> new file mode 100644
> index 000000000..abe1a2fe4
> --- /dev/null
> +++ b/SECURITY
> @@ -0,0 +1,61 @@
> +Security Policy
> +===============
> +
> +To report a vulnerability see "Reporting a Vulnerability" below.
> +
> +
> +Security Incident Policy
> +========================
> +
> +Security bug reports are treated with special attention and are handled
> +differently from normal bugs. In particular, security sensitive bugs are not
> +handled in public but in private. Information about the bug and access to it
> +is restricted to people in the security bug group, the individual engineers

Who is the “security bug group”?

> +that work on fixing it, and any other person who needs to be involved for
> +organisational reasons. The process is handled by the security team, which
> +decides on the people involved in order to fix the issue. It is also
> +guaranteed that the person reporting the issue has visibility into the process
> +of fixing it. Any security issue gets prioritized according to its security
> +rating. The issue is opened up to the public in coordination with the release
> +schedule and the reporter.
> +
> +
> +Disclosure Policy
> +=================
> +
> +Everyone involved in the handling of a security issue - including the reporter -
> +is required to adhere to the following policy. Any information related to

Are you sure you can put these restrictions on the reporter?

> +a security issue must be treated as confidential and only shared with trusted
> +partners if necessary, for example to coordinate a release or manage exposure
> +of clients to the issue. No information must be disclosed to the public before
> +the embargo ends. The embargo time is agreed upon by all involved parties. It
> +should be as short as possible without putting any users at risk.
> +
> +
> +Supported Versions
> +==================
> +
> +Only the most recent version of the GRUB is supported.
> +
> +While there's currently no bug bounty program we appreciate every report.
> +
> +
> +Reporting a Vulnerability
> +=========================
> +
> +The security report has to be encrypted with the PGP keys and send to ALL email

s/has to be/should be/

I guess you will look at these reports even if they are not encrypted?

> +addresses listed below. Every vulnerability report will be assessed within
> +72 hours of receiving it. If the outcome of the assessment is that the report
> +describes a security issue, the report will be transferred into an issue on the
> +internal vulnerability project for further processing. The reporter is updated
> +on each step of the process.
> +
> +* Contact: Daniel Kiper <daniel.kiper@oracle.com> and
> +           Daniel Kiper <dkiper@net-space.pl>
> +* PGP Key Fingerprint: BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
> +
> +* Contact: Alex Burmashev <alexander.burmashev@oracle.com>
> +* PGP Key Fingerprint: 50A4 EC06 EF7E B84D 67E0  3BB6 2AE2 C87E 28EF 2E6E
> +
> +* Contact: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
> +* PGP Key Fingerprint: E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209


Kind regards,

Paul

