Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrUi0-0000nd-RM
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 06:40:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrUhz-0000nY-SE
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:40:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrUhz-0000nM-6w
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:40:55 -0400
Received: from [199.232.76.173] (port=46804 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrUhz-0000nJ-1Z
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:40:55 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:17580)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MrUhy-00036f-KK
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:40:54 -0400
Received: by fg-out-1718.google.com with SMTP id 22so990934fge.12
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 03:40:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Fgktr5YUxyVLD9QsIXfXuLbN5VczEKgvJWQiZfeQRow=;
	b=hucHLIh522PYGM/YSjXj17PKa8KW1it42k8pgfYlKBQjrey3MOMOXpokLqOEXWfcIu
	qj3SZHXxlKJuatCEWBupWUAFs6l0c1y5bpwCB05/LvQUxBUqOyiEVjqeIxZXCD3YLStH
	Nqy1gDeEoNWawc6EjwZHGbG5qHusmjJr41WaE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Tjv3/lJU4K8fCCoE7W11aFk18Ass535i5c7xOqGvCjH0mpu57H8ASZDN2hXck5uD2/
	GJAxL4ANvlhsm4AJORycNs7Wc+PuNYDBLdNogqC/CjlgqZD5uENTbDaPezhjihf6sXRD
	x7Vl109POzS83sCRfdH7UwS2SpTo+HmVBJ4QM=
MIME-Version: 1.0
Received: by 10.86.226.32 with SMTP id y32mr1686540fgg.77.1253961653613; Sat, 
	26 Sep 2009 03:40:53 -0700 (PDT)
In-Reply-To: <20090926091338.GW13423@riva.ucam.org>
References: <ad2655cb0909260128y1fe1902bm11dcdafebbba8906@mail.gmail.com>
	<20090926085720.GV13423@riva.ucam.org>
	<ad2655cb0909260207h8fc6da3tb23695d1ba39cad9@mail.gmail.com>
	<20090926091338.GW13423@riva.ucam.org>
Date: Sat, 26 Sep 2009 11:40:53 +0100
Message-ID: <ad2655cb0909260340l1e209f91se19fc3d6ac202b9@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Protection of boot sector and embedded area
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Sep 2009 10:40:56 -0000

2009/9/26 Colin Watson <cjwatson@ubuntu.com>:
>
> In any case, run 'sudo dpkg-reconfigure grub-pc' and make sure no
> devices are selected for the "GRUB install devices:" question.
>
Thank you. Just out of interest, where is the answer to that question stored?
Just to clarify, by selecting "no devices", grub boot sector will
never be installed/upgraded automatically?


