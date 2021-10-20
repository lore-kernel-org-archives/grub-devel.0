Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1md5LJ-0005iI-Rc
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2021 02:44:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48412)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1md5LI-0005i1-BI
 for grub-devel@gnu.org; Wed, 20 Oct 2021 02:44:52 -0400
Received: from mout.gmx.net ([212.227.17.21]:55385)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1md5LG-0007Mv-JM
 for grub-devel@gnu.org; Wed, 20 Oct 2021 02:44:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1634712286;
 bh=ZnSPCDcm8a+QfemY/0qpFUJaEotvljWrX0XsElWaAII=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=DEivRtDOKZS8HdyBXO3DyWkICv7QaUoCvfcJffWqK+SKZe+GoTHiVFacbermfcxvd
 tHeAHjV6bm9EeBysqRvBUyAROvQ6hdYpH6FWgmvl0VS8KqIOXrzDz2tXVDqgC95mXo
 spllBIzJS3isVkUy6aWl8mrWs+ObNn8sqqpolc4w=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([84.179.245.151]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1Mw9QC-1mtWEE2GAe-00s8RG; Wed, 20 Oct 2021 08:44:46 +0200
Date: Wed, 20 Oct 2021 08:45:55 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Cc: rharwood@redhat.com
References: <jlglf2o67tg.fsf@redhat.com>
In-Reply-To: <jlglf2o67tg.fsf@redhat.com>
Message-Id: <5967365596703349800@scdbackup.webframe.org>
X-Provags-ID: V03:K1:k+94Bub5uucwJdEGVEJBkrb14Wac4+ohNNR+uMYbqzxKRqA/CrB
 3sLtA/tBOt0sP+IOM3Jc3TD6AmfVWzv3QLd9W486Ucm3to1kUAtJERSxLfRXLAkzB8zVWUe
 cUmUILUmjKTX/BakO6qGJWMj7IvmU7lSDlRVr4Q7k0BrhGRAV0YDGwf10S4bJNaaliorOMe
 r3TdItX4RqBhbJp8ECiKA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:4BG/JPOh8bA=:bQ8AHPyziKqrYvFnucS0d8
 L6wWPwSMlEdQHW8psY9paXWSw/B/ePzJnVfe3FnPbtULb0hI7ucT0drnnFCfFEQN99O4xCTwb
 TOv4Q5L7Pv8ysUgN9yT/LApkOpDe4dsYrIVQzxX9IdNhftMXBFjPyqR0/ChWEbQsUfo1Vl6Ns
 hgW7FXahprb/hWU4bl30USoOAKmtfCnqjjAD50qvVsuYNE1vp5EF5iFikimhmAqKbbkAP2UfI
 EN9knEIouzNBOX/CJDKn5NX+tHhUje3nK3XS7N/+05CYY0B/VMZR52VvGSVlYElZ9Ek+4ptUv
 LLSY+8f9vc+CL0gmoorQaodsMtqOOcsvAEGmd9qOcVEpY4qLeRMtTOisjYLwbPlIJcZPt3hRw
 uW69E9BTWkBC7DkywoEY8QrMhq5MJlDFOWO6+pTnMvfAOPjcGAAitVVUXjTCeAdMRfAAgkqko
 5DXSDVAFO1MV9ezpzGgYG+5iB2XkpCY8YCio/TaD1IZbLwp9KbmjbKQIWzxYjEpVfD6Fr25Rm
 2kLjHAXQj2Oi6krdW6UGk1k5ZiLLCOmGyBTdGqeSSFnKqi+TUPPr/DWVE4cXq12ZsFVVIgClw
 mQyf1oQoFUhg3l+M5aQBVqnQo2vH1MWRQSBSehNTGPeGDteWg+Yv2LqY5kAVtOdTDng3KUP6l
 yNGdsuLVo/Tb4+IM9Ceb6ptm134ZML/lmDZR8PMNEYy823WfDoc1zSXdtdkMLTCb48Scvepvh
 E3wxeKzX/HA8tfnfrVRtInmE+b8hzzi9jN+VTCt9k7+eDpGpxEUnWYEaDCdFIcNWQKV+oyl6e
 ryEDWWklvk3ubPJXJrI5DEH2MGg6LUouJqWI2KCpqnbqTsmCyptXT4Is3M3mUm7uLaJ/72aBl
 vi0nUeNya/v48qLxaJD09jv1Hc2DIWuThgrlljSJuc6/yDMCvNsFf2QYA6JPBjgfivw1L4ph/
 kR0Z5yUUC6uSpAhUukIJSTq0RVlHckBdG6lJcIPfyn+yUtq2ErXY5wS4hTpSO2+e4L1F4th+u
 z8nMBsfHf+LNw/Er8kq2pbVBNAuk9hhgbqx2QUdqiy9U/uD0F74b3dO+/XfE/3Eqo8+6gjJ/i
 K0bNtlZ5gSCDqM=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 20 Oct 2021 06:44:52 -0000

Hi,

Robbie Harwood wrote:
>     dl.c:694:
>     add-symbol-file ...
>     dl.c:694:
>     add-symbol-file ...
>     dl.c:694:
>     add-symbol-file ...
>
> You can't easily copy-paste that into gdb.  It needs to be processed to
> remove the file:line stuff.

How about hiding the "dl.c" lines behind a "#" ?

    # dl.c:694:
    add-symbol-file ...

I don't find the current gdb documentation online from GNU, but
  https://sourceware.org/gdb/current/onlinedocs/gdb/Command-Syntax.html#Co=
mmand-Syntax
looks young and promises
  "Any text from a # to the end of the line is a comment; it does nothing.=
"
(All gdbs i ever saw fulfill this promise.)


Have a nice day :)

Thomas


