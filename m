Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfppQ-0000Xu-Gc
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2020 15:10:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54852)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luto@kernel.org>) id 1jfnf3-0001wt-Cl
 for grub-devel@gnu.org; Mon, 01 Jun 2020 12:51:41 -0400
Received: from mail.kernel.org ([198.145.29.99]:32770)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luto@kernel.org>) id 1jfnf2-0001u0-5M
 for grub-devel@gnu.org; Mon, 01 Jun 2020 12:51:40 -0400
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mail.kernel.org (Postfix) with ESMTPSA id 7E9AA20878
 for <grub-devel@gnu.org>; Mon,  1 Jun 2020 16:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=default; t=1591030297;
 bh=ehIgjqfbBBjxDPUjD2WX+8FA7eGuKdelQD+KI1hrAg0=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=uXO8ySExjM2Fo4MQ6Xeg5b01OrE4WYgaXZuCMxO9s/SmQ1An0pmbF2nfDt3SoDuzr
 3G5cpXO8S3WieWOYfhvTIAsbl0pwhQYG0qRmqfOZ2AyTyYG8jsDz7PdXwcnwfrpHWu
 8ngXfjRabAdR8GZAGBzjMUEJ5D24y3vHlccwnHHs=
Received: by mail-wm1-f46.google.com with SMTP id q25so230696wmj.0
 for <grub-devel@gnu.org>; Mon, 01 Jun 2020 09:51:37 -0700 (PDT)
X-Gm-Message-State: AOAM532JSuldde4V81RLQ6mSQV4ZFRZAQ4G7hFCobWlu/Fznwyfv9BM8
 sRQ66uYiBBzocDbW+CtMmO5qvu2Jlg0crjyH912IvA==
X-Google-Smtp-Source: ABdhPJxTbhyy5JlsvE6bc8xkZzvDwdVQHFocVib0238l3FWMXeebYTBbDyNENu2bwwiGB3rzKLw990EquTaln20n2ek=
X-Received: by 2002:a1c:abc3:: with SMTP id u186mr206945wme.21.1591030295821; 
 Mon, 01 Jun 2020 09:51:35 -0700 (PDT)
MIME-Version: 1.0
References: <20200504232132.23570-1-daniel.kiper@oracle.com>
 <2dad6366d2fceb0a9e36f284a8ed5a8ed86d8756.camel@linux.intel.com>
 <20200507110634.2yvzirauq5md7d2q@tomti.i.net-space.pl>
 <d1b55f25-e54c-b259-8836-d834a572de3b@apertussolutions.com>
In-Reply-To: <d1b55f25-e54c-b259-8836-d834a572de3b@apertussolutions.com>
From: Andy Lutomirski <luto@kernel.org>
Date: Mon, 1 Jun 2020 09:51:23 -0700
X-Gmail-Original-Message-ID: <CALCETrVPK=m3F84NtiU59SLyDrBNxi1ONyhH1GuOhx4aGU=_fQ@mail.gmail.com>
Message-ID: <CALCETrVPK=m3F84NtiU59SLyDrBNxi1ONyhH1GuOhx4aGU=_fQ@mail.gmail.com>
Subject: Re: [GRUB PATCH RFC 00/18] i386: Intel TXT secure launcher
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, 
 Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>, grub-devel@gnu.org, 
 LKML <linux-kernel@vger.kernel.org>, trenchboot-devel@googlegroups.com, 
 X86 ML <x86@kernel.org>, alexander.burmashev@oracle.com, 
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Ard Biesheuvel <ard.biesheuvel@linaro.org>, 
 eric.snowberg@oracle.com, javierm@redhat.com, kanth.ghatraju@oracle.com, 
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, krystian.hebel@3mdeb.com, 
 michal.zygowski@3mdeb.com, Matthew Garrett <mjg59@google.com>,
 phcoder@gmail.com, piotr.krol@3mdeb.com, Peter Jones <pjones@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=198.145.29.99; envelope-from=luto@kernel.org;
 helo=mail.kernel.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/01 12:51:38
X-ACL-Warn: Detected OS   = Linux 3.11 and newer
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 01 Jun 2020 15:10:31 -0400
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
X-List-Received-Date: Mon, 01 Jun 2020 16:51:42 -0000

On Mon, Jun 1, 2020 at 8:33 AM Daniel P. Smith
<dpsmith@apertussolutions.com> wrote:
>
> On 5/7/20 7:06 AM, Daniel Kiper wrote:
> > Hi =C5=81ukasz,
> >
> > On Tue, May 05, 2020 at 04:38:02PM +0200, Lukasz Hawrylko wrote:
> >> On Tue, 2020-05-05 at 01:21 +0200, Daniel Kiper wrote:
>
> ...
>
> >> In OS-MLE table there is a buffer for TPM event log, however I see tha=
t
> >> you are not using it, but instead allocate space somewhere in the
> >
> > I think that this part requires more discussion. In my opinion we shoul=
d
> > have this region dynamically allocated because it gives us more flexibi=
lity.
> > Of course there is a question about the size of this buffer too. I am
> > not sure about that because I have not checked yet how many log entries
> > are created by the SINIT ACM. Though probably it should not be large...
> >
> >> memory. I am just wondering if, from security perspective, it will be
> >> better to use memory from TXT heap for event log, like we do in TBOOT.
> >
> > Appendix F, TPM Event Log, has following sentence: There are no
> > requirements for event log to be in DMA protected memory =E2=80=93 SINI=
T will
> > not enforce it.
> >
> > I was thinking about it and it seems to me that the TPM event log does
> > not require any special protections. Any changes in it can be quickly
> > detected by comparing hashes with the TPM PCRs. Does not it?
> >
>
> I think it would be beneficial to consider the following in deciding
> where the log is placed. There are two areas of attack/manipulation that
> need to be considered. The first area is the log contents itself, which
> as Daniel has pointed out, the log contents do not really need to be
> protected from tampering as that would/should be detected during
> verification by the attestor. The second area that we need to consider
> is the log descriptors themselves. If these are in an area that can be
> manipulated, it is an opportunity for an attacker to attempt to
> influence the ACM's execution. For a little perspective, the ACM
> executes from CRAM to take the most possible precaution to ensure that
> it cannot be tampered with during execution. This is very important
> since it runs a CPU mode (ACM Mode) that I would consider to be higher
> (or lower depending on how you view it) than SMM. As a result, the txt
> heap is also included in what is mapped into CRAM. If the event log is
> place in the heap, this ensures that the ACM is not using memory outside
> of CRAM during execution. Now as Daniel has pointed out, the down side
> to this is that it greatly restricts the log size and can only be
> managed by a combination of limiting the number of events and
> restricting what content is carried in the event data field.

Can you clarify what the actual flow of control is?  If I had to guess, it'=
s:

GRUB (or other bootloader) writes log.

GRUB transfers control to the ACM.  At this point, GRUB is done
running and GRUB code will not run again.

ACM validates system configuration and updates TPM state using magic
privileged TPM access.

ACM transfers control to the shiny new Linux secure launch entry point

Maybe this is right, and maybe this is wrong.  But I have some
questions about this whole setup.  Is the ACM code going to inspect
this log at all?  If so, why?  Who supplies the ACM code?  If the ACM
can be attacked by putting its inputs (e.g. this log) in the wrong
place in memory, why should this be considered anything other than a
bug in the ACM?

If GRUB is indeed done by the time anyone consumes the log, why does
GRUB care where the log ends up?

And finally, the log presumably has nonzero size, and it would be nice
not to pin some physical memory forever for the log.  Could the kernel
copy it into tmpfs during boot so it's at least swappable and then
allow userspace to delete it when userspace is done with it?

