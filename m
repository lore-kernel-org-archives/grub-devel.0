Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5SdW-000820-41
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2022 09:21:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p5Scy-0007nX-VN
 for grub-devel@gnu.org; Wed, 14 Dec 2022 09:21:10 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p5Sct-0005yy-Ag
 for grub-devel@gnu.org; Wed, 14 Dec 2022 09:20:55 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50060 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152567AbiLNOUm (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Dec 2022 15:20:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Dec 2022 15:20:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, development@efficientek.com,
 diegodo@linux.vnet.ibm.com, dja@axtens.net, sudhakar@linux.ibm.com,
 nasastry@in.ibm.com, Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH v2 6/6] ibmvtpm: Add support for trusted boot using a
 vTPM 2.0
Message-ID: <20221214142039.cj26xn7sl6l2f2xl@tomti.i.net-space.pl>
References: <20221201211201.2915206-1-stefanb@linux.ibm.com>
 <20221201211201.2915206-7-stefanb@linux.ibm.com>
 <20221213163525.z3iywp4ti3abfwwp@tomti.i.net-space.pl>
 <d114ab36-2e67-bfa6-ddc5-f4e02aa7629f@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d114ab36-2e67-bfa6-ddc5-f4e02aa7629f@linux.ibm.com>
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
X-List-Received-Date: Wed, 14 Dec 2022 14:21:15 -0000

On Tue, Dec 13, 2022 at 01:18:34PM -0500, Stefan Berger wrote:
> On 12/13/22 11:35, Daniel Kiper wrote:
> > On Thu, Dec 01, 2022 at 04:12:01PM -0500, Stefan Berger wrote:
> > > Add support for trusted boot using a vTPM 2.0 on the IBM IEEE1275
> > > PowerPC platform. With this patch grub now measures text and binary data
> > > into the TPM's PCRs 8 and 9 in the same way as the x86_64 platform
> > > does.
> > > +}
> > > +
> > > +grub_err_t
> > > +grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t pcr,
> > > +		  const char *description)
> > > +{
> > > +  grub_err_t err = tpm_init ();
> >
> > This should happen on module load. Then code in tpm_init() and here should
> > be much simpler.
>
> I tried moving this into GRUB_MOD_INIT() but at that point it doesn't
> succeed to find the device it seems. I have to repeat the tpm_init ()
> call then later on in this function here when an actual measurement is
> to be done and then it is able to find the device. I'd rather leave it
> as-is now.

Hmmm... It looks like a bug in a firmware or initial TPM communication
fails/timeouts for some reason. Do not you loose some initial
measurements this way? Could you check what will happen when you call
tpm_init() from GRUB_MOD_INIT 10, 50, 100 times?

> It looked like this:
>
> GRUB_MOD_INIT (ibmvtpm)
> {
>   init_success = tpm_init ();
> }
>
> GRUB_MOD_FINI (ibmvtpm)
> {
>   if (tpm_ihandle != IEEE1275_IHANDLE_INVALID)
>     grub_ieee1275_close (tpm_ihandle);
> }

LGTM... Weird...

Daniel

