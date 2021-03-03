Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHVIk-00065o-3w
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 12:28:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lHVIj-00064j-8K
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:28:45 -0500
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e]:42983)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lHVIh-0008MH-Gx
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:28:44 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id B0CF6460D13; Wed,  3 Mar 2021 12:28:40 -0500 (EST)
Date: Wed, 3 Mar 2021 12:28:40 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Didier Spaier <didier@slint.fr>
Subject: Re: [SECURITY PATCH 116/117] templates: Disable the os-prober by
 default
Message-ID: <20210303172840.ivskvp3mwr5k4uqz@csclub.uwaterloo.ca>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-116-daniel.kiper@oracle.com>
 <8c50d25f-b30a-9307-0777-b0e04adc934f@slint.fr>
 <20210303131304.hrcrsbulduzgwwi6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210303131304.hrcrsbulduzgwwi6@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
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
X-List-Received-Date: Wed, 03 Mar 2021 17:28:45 -0000

On Wed, Mar 03, 2021 at 02:13:04PM +0100, Daniel Kiper wrote:
> On Tue, Mar 02, 2021 at 10:49:16PM +0100, Didier Spaier wrote:
> > Le 02/03/2021 à 19:02, Daniel Kiper a écrit :
> > > From: Alex Burmashev <alexander.burmashev@oracle.com>
> > > diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
> > > index 1b91c102f..80685b15f 100644
> > > --- a/util/grub.d/30_os-prober.in
> > > +++ b/util/grub.d/30_os-prober.in
> > > @@ -26,7 +26,8 @@ export TEXTDOMAINDIR="@localedir@"
> > >   . "$pkgdatadir/grub-mkconfig_lib"
> > > -if [ "x${GRUB_DISABLE_OS_PROBER}" = "xtrue" ]; then
> > > +if [ "x${GRUB_DISABLE_OS_PROBER}" = "xfalse" ]; then
> > > +  gettext_printf "os-prober will not be executed to detect other bootable partitions.\nSystems on them will not be added to the GRUB boot configuration.\nCheck GRUB_DISABLE_OS_PROBER documentation entry.\n"
> > >     exit 0
> > >   fi
> >
> > This is confusing: now to get boot entries from os-prober one have to
> > set:
> > GRUB_DISABLE_OS_PROBER=true
> > in /etc/default/grub.
> >
> > Either revert that, or (better, in my opinion) label the variable
> > GRUB_ENABLE_OS_PROBER and set it to false by default.
> 
> When we worked on this patch we considered that. However, after some
> thinking we stated that renaming to GRUB_ENABLE_OS_PROBER will make
> more confusion. So, we decided to stick to existing name even if it
> is not the best one.

How does that make any sense?

You can disable it by default, but leave the meaning of true and false
and the name the same.  Someone would then have to explicitly set
GRUB_DISABLE_OS_PROBER to false if they want to use it still.  At least
then it makes some sense.

And what does the code do now if someone already has it set to true in
order to disable it, as is in all existing examples and documentation
about the option?  Does it now actually get enabled which is the opposite
of what they wanted?

Something sure looks wrong with this.

-- 
Len Sorensen

