Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN4Vl-0005v8-6y
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 18:23:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42135)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gN4Vj-0005ur-5J
	for grub-devel@gnu.org; Wed, 14 Nov 2018 18:23:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gN4Vi-0002Im-7m
	for grub-devel@gnu.org; Wed, 14 Nov 2018 18:23:51 -0500
Received: from mail-it1-x144.google.com ([2607:f8b0:4864:20::144]:54972)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gN4Vh-0002HE-Fh
	for grub-devel@gnu.org; Wed, 14 Nov 2018 18:23:50 -0500
Received: by mail-it1-x144.google.com with SMTP id a205-v6so21123183itd.4
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 15:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=oqWOwtpecg6jasrJu3mf79+QKdKS5oAZ9pCJW8/UFm4=;
	b=hKfKUeydB3vAAxZcwLSX7/AAqbPWjbpKNp0ysFxqSlU/pq/eQBEV047vCA9u+osi6y
	IAye9brZPw8OnEnE/0f5t7bQacqv5CWwBC2Rvs5dtu83UpYuhoIXbI+LexDDKD6Rx9NN
	GpPYJmD5t6nFRqg5F9pyLzNLVbroUEjZDlYzNFHizqBjhrPmDLk/W1B9JhfnGD4rwc8T
	CnMLNsvuh4RgWBH5pwUDq9ymRd/ckJGBlSmPvXQgKQRhBuqYt7o7MSfUCw1MVr+U3x2y
	d03n95Uc80HzN612/9qqKIWDZysFoQCK1U6TOCVPorxH+MI1pHAkH8+tSqaX2ioriItN
	dvgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=oqWOwtpecg6jasrJu3mf79+QKdKS5oAZ9pCJW8/UFm4=;
	b=pG9O4nf4u9QvaNmvOQasAt7cewjzxMA6FKa+x4KRVcbx71UFgGFEgSi7n/EDmZNRLx
	hjCeH9POKjguGpr66m7ftPbwk/EsHfK4giwTojzmy15LJl+A6Fw4v/nFdZ9IboEm5XM4
	QQXE4pv7vhubhwGBBTdpo9knHYNCnP+y3g2T8wuLyawojPOHXn8arkhkeXFr0Ab06tvB
	gFOQIYlSpvAtZ7iWThalQsj4uMkkIEp0oiDXEutK6cUPUX7OmCHm8lij+zVt/TXWIOu7
	fjmyvcRZJCdDmkT9rfci9uelSbuwucLfyouEVVP+kaVANTAHEp/FVVzTvfXqepbFS6Et
	TG+g==
X-Gm-Message-State: AGRZ1gLvrZMvfGpNt5ojzk9o0QPEXdyw+ym35ElJTcOVJrGz+6gSyrT7
	lysyPYk+HVPS4718PjnsMSd4EwU2u1xzxowVFrLojrAes3nQOA==
X-Google-Smtp-Source: AJdET5fGnDOJ0gYLXZZZW7FkHPIldJ5t74+afK8Cf8FjW6GJzPH47ZnOrXMSh00U2slHO43zfwgr4VyE71P45QiLLJ4=
X-Received: by 2002:a02:780c:: with SMTP id p12-v6mr3798210jac.6.1542237824447;
	Wed, 14 Nov 2018 15:23:44 -0800 (PST)
MIME-Version: 1.0
References: <20181109234103.207730-1-matthewgarrett@google.com>
	<20181109234103.207730-2-matthewgarrett@google.com>
	<20181114173851.zjonwoyxv76mx54q@tomti.i.net-space.pl>
In-Reply-To: <20181114173851.zjonwoyxv76mx54q@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Thu, 15 Nov 2018 12:23:32 +1300
Message-ID: <CACdnJutwQVsf4i+Y0E89zDux6_PpQVGWGOeT5GLGrLf582mLsg@mail.gmail.com>
Subject: Re: [PATCH 2/3] verifiers: Core TPM support
To: dkiper@net-space.pl
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::144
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
X-List-Received-Date: Wed, 14 Nov 2018 23:23:51 -0000

On Thu, Nov 15, 2018 at 6:39 AM Daniel Kiper <dkiper@net-space.pl> wrote:

> Could you be more C-ish? E.g. s/Major/major/, s/Minor/minor/, etc.

These are the spec-defined member names, so I've a mild preference for
keeping them that way - it makes it easier to compare with the spec
and update stuff with later spec revisions. I've updated everything
else, I'll resend now.

