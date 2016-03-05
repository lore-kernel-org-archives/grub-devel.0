Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ac7j2-000383-GG
	for mharc-grub-devel@gnu.org; Sat, 05 Mar 2016 03:38:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49006)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ac7iz-00036y-Jr
	for grub-devel@gnu.org; Sat, 05 Mar 2016 03:38:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ac7iv-0000hg-IF
	for grub-devel@gnu.org; Sat, 05 Mar 2016 03:38:09 -0500
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:34864)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ac7iv-0000hc-4b
	for grub-devel@gnu.org; Sat, 05 Mar 2016 03:38:05 -0500
Received: by mail-lb0-x231.google.com with SMTP id bc4so84522032lbc.2
	for <grub-devel@gnu.org>; Sat, 05 Mar 2016 00:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=IozbRD3U+/lmueIpnpIj8/9oRu1Et1Q2ds1ztAyftrs=;
	b=k6oYERoApZ2VjRypeiiglV85JruZYNOmBKGGugzPQaUMfoWd4pp+f+U5Vea7ztRDPO
	SfjML3RwDsoNv6PjJbs+1LaoWVn/AkBQ5svDNxDcvUpbG1TVCYPMkCseTrk4roDSXYKq
	mSXUc0PI7ADg2FnA8pZ2WWFGPK332iHpfnGJOVHpLhja4CHzIWR1aeqSnumBQCJSMw/9
	BFdgEjppCswnK4audRs5nzupd5NOAnIK4MKfxZ/p7ElOFAPnNrGJ6X0Q3OeUAJb6K8P2
	qTj/8sHWN9Q464RC6SBsqWICBHBpp/QGVKzX408c/AxwanBhdG5S+kDVI4QWjiRO9EU+
	s0SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=IozbRD3U+/lmueIpnpIj8/9oRu1Et1Q2ds1ztAyftrs=;
	b=VTmYzj025+INwaom96w7zPiv88uB5efWq8VgF7qhFIv9srNlZ1Pcs7v5j11z/bjZEX
	6L4zEpvDIEtCw64u9uTTG3Z1y49mCVLADmcRxdDxnFxI+mlWP3JhuGQfmFnj/kF0tdgG
	G+2JpuzPIozDc9OOV879DGwil4uLnCf/a3UIJnp+e8gvUKxdVbWrR9lcM9gKJ1Tj+giA
	P/RS2tKgSK4pdMGVUJiAy/AXHlWTUeVtJahD4Est3zInkPwfl8pp6viMChh2rKxjMbDj
	yPyppBV/ZOBD9YTBaH9L3egJ2S5O3JLUoDX6GxFD8pRywHUCQjULlWrrkTJT7m/Wl0sY
	uwAA==
X-Gm-Message-State: AD7BkJL0udlGrWXAUKSOcoVsi3k0gArXNxPocjRtStC8KEGjawIE1i9A1vAcz51TEjoPUA==
X-Received: by 10.112.162.231 with SMTP id yd7mr4528231lbb.40.1457167082751;
	Sat, 05 Mar 2016 00:38:02 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id k3sm1173328lbp.9.2016.03.05.00.38.01
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 05 Mar 2016 00:38:01 -0800 (PST)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>,
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <56DA9AE8.3010006@gmail.com>
Date: Sat, 5 Mar 2016 11:38:00 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <20160304200641.GC27106@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::231
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Sat, 05 Mar 2016 08:38:11 -0000

04.03.2016 23:06, Peter Jones пишет:
> On Wed, Mar 02, 2016 at 03:01:03PM +0000, Vladimir 'phcoder' Serbinenko wrote:
>> Hello, all. I went through the list of bugs and created a shortlist of bugs
>> that need to be looked at for 2.02. I have marked them with plan_release_id
>> set to 2.02.
>> Statistics: [1]
>> Search (with loads of false positives unfortunately): [2]
>> Not every bug there is a release blocker, for some of them it just would be
>> nice to know status before releasing. Some of them are probably already
>> fixed.
>>
>> Additionally I created a category "Hardware specific" [3]. Bugs there are
>> not release blockers but fixing them could benefit the release.
> 
> In the interest of fixing them up eventually, here's a chunk
> of ones that look reasonably well-suited for upstream without much work
> on them, which I've rebased against your master branch today.
> 
> https://github.com/vathpela/grub2-fedora/tree/for-upstream
> 
> Most of these are not critical for this release - really only 3 of them.
> Here are some notes on each; I can send them individually to the list if
> you think it's worthwhile.
> 
> There are only a couple that are "critical", and we really want in this
> release:
> 
> bf4d216 Fix crash on http

Fixed differently in 92c8f58d973a621890e302cba3d80fe0bbc208d7

> 78b3509 Update to minilzo-2.08

I know. But the sheer size of update makes me afraid of doing it now.

> eaa05aa Failed config now returns exit code (#1252311)
> 

I think it makes sense.

> Then these are just generic network handling patches:
> 
> 836b528 DHCP client ID and UUID options added.

Use case would be interesting. You can query arbitrary option already.

> eb1adf5 trim arp packets with abnormal size
> 

nb is not used anywhere in this branch, so I do not understand what this
code does at all.

> And these are hardware specific.  They're not critical, in the sense
> that I can keep carrying them if you have any problems and we can work
> it out for the /next/ release.
> 
> beee9fc Add vlan-tag support on IBM PPC machines

Yes, openSUSE (and I think SUSE) also carries variant of this patch. We
probably need to revisit it.

> 93a6fae IBM client architecture (CAS) reboot support

Is in (open)SUSE as well

> 297d32d for ppc, reset console display attr when clear screen

Does not apply cleanly to upstream (is on top of some other patch?)

> 0ca5375 Disable GRUB video support for IBM power machines
> 

Is in (open)SUSE as well

> 2f3c666 Add support for UEFI operating systems returned by os-prober

We already support it for quite some time, although differently (based
on os-prober support).

> 05f2dc3 Make efi machines load an env block from a variable

This needs discussion. As well, as openSUSE "store environment block in
btrfs reserved area" patch. And there was intention to use PV reserved
areas for it as well.

> 1f1a695 Make "exit" take a return code.
> 

What about
https://lists.gnu.org/archive/html/grub-devel/2016-01/msg00049.html and
followup?

> The rest are all about the git repo and compilers and similar.  These
> are well into "nice to have" for 2.02.  I can re-send them after the
> release, they're just what's left on my list that's pretty close to
> ready for upstream.
> 
> cb62c40 Mark po/exclude.pot as binary so git won't try to diff nonprintables.

Does it cause a problem? It does not look like there are many of them.

> e0bb91a Fix bzr's ignore artificats in .gitignore
> ecaecc9 Add some __unused__ where gcc 5.x is more picky about it.

How this can become unused?

>  grub_gettext_env_write_lang (struct grub_env_var *var
>   			     __attribute__ ((unused)), const char *val)
>   {
>  -  grub_err_t err;
>  +  grub_err_t __attribute__((__unused__)) err;
>     err = grub_gettext_init_ext (&main_context, val, grub_env_get ("locale_dir"),
>   			       grub_env_get ("prefix"));
>     if (err)

And in normal, entry is used. So more detailed explanation how either of
them become unused is needed (and BTW it is compiled with gcc 5.x on
openSUSE and apparently without errors).


> e704140 Move bash completion script (#922997)

Well, this is obvious compatibility question. Is there any way to detect
it at configure time? Does bash have pkg-config or similar?

> bc5d351 Allow "fallback" to include entries by title, not just number.

What about multiple entries? fallback allows them.

> 7401bf6 Honor a symlink when generating configuration by grub2-mkconfig

Makes sense

> 5212412 Fix bad test on GRUB_DISABLE_SUBMENU.

What is bad here? The documented valued is "y".

> 73545c7 Add GRUB_DISABLE_UUID.
> 

If name as detected by GRUB is correct, there will be no search because
hints will be correct (just direct verification that device is indeed
correct). If name is wrong you need search, otherwise you fail to boot
or boot wrong binary. I do not see what we gain here.

>> I would also appreciate if distros would tell which patches they would
>> carry if 2.02 was released as it is now. If some patches are in more than 1
>> distro we probably need to look into including them.
> 
> Well, I have a bunch of patches that need to be clean up (or even
> re-examined), and I've also got the secure-boot branch here:
> 
> https://github.com/vathpela/grub2-fedora/tree/sb
> 
> Which is all the patches distros should be carrying to work with Secure
> Boot correctly.  This branch is also recently rebased against master,
> though I'm not sure what the current thinking is regarding their path
> upstream.
> 

Personally I'd rather include support for it. I'm tired of linux vs.
linuxefi nightmare, and patches have been in the wild long enough.

