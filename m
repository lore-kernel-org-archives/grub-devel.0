Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gX8lo-0004N5-Qi
	for mharc-grub-devel@gnu.org; Wed, 12 Dec 2018 12:58:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48922)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gX8ln-0004Mr-Ld
	for grub-devel@gnu.org; Wed, 12 Dec 2018 12:58:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gX8lm-0003Fx-TH
	for grub-devel@gnu.org; Wed, 12 Dec 2018 12:58:03 -0500
Received: from mail-it1-x141.google.com ([2607:f8b0:4864:20::141]:51029)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gX8lm-00038V-Mn
	for grub-devel@gnu.org; Wed, 12 Dec 2018 12:58:02 -0500
Received: by mail-it1-x141.google.com with SMTP id z7so10402775iti.0
	for <grub-devel@gnu.org>; Wed, 12 Dec 2018 09:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=NWEJCi2yp4fO04fTPEr7Ms4CGH4np6BjDIR4O4pptsM=;
	b=aeFrvtwodkhpzbeEEq8zGIiNpF52q4xTIPFarF+rc0o3vNNVSARpu48+48ElQeccxB
	yMfWJqAlwIt10nrfyzZjtvAiaUaWbsytxI+aW7zW4dhMkGdoIafCyPZFOHovCsfJEon4
	wZET10n/nCkjgwHCY09KVwbcmrRLI3w6h6S/eYkAT24XWx7GaNgYKm5RJrsSAwabapS3
	BGxbANtElHAPPEI6YWKm/0tlTAwIfa2gkuIIHYXOthUgSTDAIAbhjFMeJmRa+Jz1a/q/
	MvSa8JGxlclUS9pFnRoUb0hQVFZIAp1MV/+idsm9QfS6JSzhoH+kykx82DDw2LKmlGNE
	4VUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=NWEJCi2yp4fO04fTPEr7Ms4CGH4np6BjDIR4O4pptsM=;
	b=ud/I02BjJYz+uSSzkYCc5RrnrCfq+n7xYnt+Vfe5LaNxrkJcSw9V8rBrHXmBpdiZrz
	vdgFGNK5wPIyvSrKtXVjt6sl8NAjmuEH/4ZmR06EpPoQslxYVmuXzGFz/cCFf446ukkE
	ZU+nS4wVUsO/3qokaMxuGtNBA4RMCccER2KhBMboi5I6TlQJyq3hSSa2r1bKTuTSvLII
	F3Ugd/9LVBKKGugOYTfDdR13aSDVMDPfFoRtrzE5h8qMX5Zl6cibjwMpBHSevwxNRETP
	hIeFnvY/dq2kevt8tYDfHQsxr9fTMK/cRtiL15Ddcna8Lonu584PfmUdgHA5uP1CGPH8
	+ZuQ==
X-Gm-Message-State: AA+aEWYmhTUC1wK84iOczjgxc5dNbH8tQpVgRXw7qD0+GCIt+yWjTgnC
	9DwJnpw4tM8hUODS0RasAXAAQgc9aMjr+eLTUrx11Hp53QY=
X-Google-Smtp-Source: AFSGD/UXWs/3D2yYnugCd4AxHSzIVD5817QH6aZ53KancH4c40VTvZIqFPsW8bZOkMsgqbCvdd71MkK0fBeu6jiobTw=
X-Received: by 2002:a24:5d5:: with SMTP id 204mr7046538itl.122.1544637480552; 
	Wed, 12 Dec 2018 09:58:00 -0800 (PST)
MIME-Version: 1.0
References: <20181129192810.190769-1-matthewgarrett@google.com>
	<20181129192810.190769-3-matthewgarrett@google.com>
	<20181203144817.hafb5w6vsxjq2x77@tomti.i.net-space.pl>
	<20181212143125.y6gi64xlk536apjy@tomti.i.net-space.pl>
In-Reply-To: <20181212143125.y6gi64xlk536apjy@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Wed, 12 Dec 2018 09:57:48 -0800
Message-ID: <CACdnJutGxeQS2CshPVzi49skK0yQqrQSEoYHS30ws8DaGvnbNA@mail.gmail.com>
Subject: Re: [PATCH V3 3/3] verifiers: Add TPM documentation
To: dkiper@net-space.pl
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::141
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 12 Dec 2018 17:58:04 -0000

On Wed, Dec 12, 2018 at 6:31 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Dec 03, 2018 at 03:48:17PM +0100, Daniel Kiper wrote:
> > On Thu, Nov 29, 2018 at 11:28:10AM -0800, Matthew Garrett wrote:
> > > Describe the behaviour of grub when the TPM module is in use.
> > >
> > > Signed-off-by: Matthew Garrett <mjg59@google.com>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > If there are no objections I will apply the patch series in a week or so.
>
> Pushed. However, I have had to change "enable = efi;" to "enable = x86_64_efi;"
> in grub-core/Makefile.core.def. Otherwise ARM EFI builds would be broken.
> I hope that this is not a problem for you.

Hmm, this should have been architecture independent - what was the
failure? I can send a followup patch to fix that up.

