Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcTha-0002ri-DE
	for mharc-grub-devel@gnu.org; Mon, 01 Oct 2007 18:25:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IcThX-0002mO-Mq
	for grub-devel@gnu.org; Mon, 01 Oct 2007 18:25:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IcThW-0002jG-2f
	for grub-devel@gnu.org; Mon, 01 Oct 2007 18:25:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IcThV-0002iq-Qz
	for grub-devel@gnu.org; Mon, 01 Oct 2007 18:25:17 -0400
Received: from nz-out-0506.google.com ([64.233.162.226])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IcThV-0002Wa-KE
	for grub-devel@gnu.org; Mon, 01 Oct 2007 18:25:17 -0400
Received: by nz-out-0506.google.com with SMTP id f1so2786960nzc
	for <grub-devel@gnu.org>; Mon, 01 Oct 2007 15:25:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=smYwI8PbW6PEV4dfj1BebxAW6TwfHLPOQXfmcrcNYFs=;
	b=CNthvVvZDIoF3xOjuzGcz2MFfKMKjLL1u7V3Xkh7W89dpg5Sl+yhl1Arlp9C1u6gXz4Q7ShyZFbuEMuk5jq/FC/ubf5u7SnK6cTog9p52FrWPvqR5pO3izzcgKMy5ixvf9OK32JcoVfjf1t3QkpsDfJhFf5mFF5rYOs7b4z03AY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=U21LJx6m5pgz76YDGdoG+G8uW783wRPasBHc6mcJqlSGkg7HgiyIbD4ghTuIGYdCJw9occR2JXcg48b6OubCHRigXKiVDa7iM/WHg2RvV0qdQrvPkbg8I3VUh3kt3Fos8RLGJiiQjQyiKkYYHZIcqpyt8IHVoFbwC19C5HNAn6Y=
Received: by 10.114.199.1 with SMTP id w1mr1300852waf.1191277515858;
	Mon, 01 Oct 2007 15:25:15 -0700 (PDT)
Received: by 10.114.126.17 with HTTP; Mon, 1 Oct 2007 15:25:15 -0700 (PDT)
Message-ID: <8a2a06bb0710011525o2f5b6ce3g87fc648fcbeaa886@mail.gmail.com>
Date: Tue, 2 Oct 2007 00:25:15 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070930201035.GA12468@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070727103310.GA1539@powerlinux.fr>
	<20070729193011.GA7033@aragorn> <20070730201138.GA27359@aragorn>
	<fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
	<20070731143823.GA16557@aragorn>
	<fb412d760707310855n31bdeea5j6e1201d2c9d6e9fe@mail.gmail.com>
	<20070731194232.GA19385@aragorn>
	<fb412d760708011034l26550f33t1486179d6644b147@mail.gmail.com>
	<20070801182716.GA12782@aragorn> <20070930201035.GA12468@thorin>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix memory management on efika/pegasos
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
X-List-Received-Date: Mon, 01 Oct 2007 22:25:20 -0000

Hell[o]

> [...]

I just checked cvs grub2 with this patch on older version of pegasos
firmware (1.2 - 20040810) and it seems to fail with out of memory
message.

Then it seems to fix problem for efika and for latest version of
pegasos firmware.

-- 
--- Marcin 'Morgoth' Kurek ---


