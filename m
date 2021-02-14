Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lB8IA-0001jC-EB
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2021 22:41:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40656)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lB8I9-0001j3-Fd
 for grub-devel@gnu.org; Sat, 13 Feb 2021 22:41:49 -0500
Received: from bedivere.hansenpartnership.com ([96.44.175.130]:48190)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lB8I4-0002D7-Rq
 for grub-devel@gnu.org; Sat, 13 Feb 2021 22:41:49 -0500
Received: from localhost (localhost [127.0.0.1])
 by bedivere.hansenpartnership.com (Postfix) with ESMTP id A57FE12800AA
 for <grub-devel@gnu.org>; Sat, 13 Feb 2021 19:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1613274098;
 bh=4X13qe8h9FfiqZh6k4PGCj+sANtiGTTS11/yQKwQndk=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=mK4IxwPRtwrPAbJRT3riSWDgOey6ovWI+YhRs4u1lO5QdTxt+N9BiU2Q8aGYNur4G
 nINv3sxaAFVovtdpHvUwc+w62NgqXbdZGy+E2dvVhQud1Qyk8fSpwwevgJistN6h8Y
 MFrGiJJB0Y6orUcWEREz+buFLx12PLMFbicf4G6I=
Received: from bedivere.hansenpartnership.com ([127.0.0.1])
 by localhost (bedivere.hansenpartnership.com [127.0.0.1]) (amavisd-new,
 port 10024) with ESMTP id JU3BsP7MuNzR for <grub-devel@gnu.org>;
 Sat, 13 Feb 2021 19:41:38 -0800 (PST)
Received: from jarvis.int.hansenpartnership.com (unknown
 [IPv6:2601:600:8280:66d1::c447])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by bedivere.hansenpartnership.com (Postfix) with ESMTPSA id 5F8FE12800A0
 for <grub-devel@gnu.org>; Sat, 13 Feb 2021 19:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1613274098;
 bh=4X13qe8h9FfiqZh6k4PGCj+sANtiGTTS11/yQKwQndk=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=mK4IxwPRtwrPAbJRT3riSWDgOey6ovWI+YhRs4u1lO5QdTxt+N9BiU2Q8aGYNur4G
 nINv3sxaAFVovtdpHvUwc+w62NgqXbdZGy+E2dvVhQud1Qyk8fSpwwevgJistN6h8Y
 MFrGiJJB0Y6orUcWEREz+buFLx12PLMFbicf4G6I=
Message-ID: <830cb09f819436e29288d5bc16def9b0cfc48244.camel@HansenPartnership.com>
Subject: Re: RFC: Grub project management
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Sat, 13 Feb 2021 19:41:37 -0800
In-Reply-To: <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.34.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=96.44.175.130;
 envelope-from=James.Bottomley@HansenPartnership.com;
 helo=bedivere.hansenpartnership.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sun, 14 Feb 2021 03:41:49 -0000

On Thu, 2021-02-11 at 23:50 -0500, Eli Schwartz wrote:
[...]
> It would probably make more sense to use a patchwork configured to
> run CI on incoming patches, and maybe even respond to the mailing
> list with status reports.
> 
> e.g.
> 
> https://lists.sr.ht/~sircmpwn/sr.ht-dev/patches/20108
> 
> (Using a patchwork also prevents patches from disappearing!)

QEMU uses patchew:

https://github.com/patchew-project/patchew

It collects the patch set, merges into current and runs CI testing.  It
can be set up to email the test results as a reply, so it saves a lot
of review time.  It's got quite a nice mailing list interface.  You can
see what it shows with one of my QEMU patch sets:

https://patchew.org/QEMU/20210204193939.16617-1-jejb@linux.ibm.com/

You see the test results and also a diff of what changed from v2 of the
submit.

It seems to work with external mailing lists and any external git repo.
It's not perfect, but it seems to work for a variety of projects as you
can see by www.patchew.org

James



