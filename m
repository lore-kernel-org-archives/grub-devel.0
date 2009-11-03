Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5Jx0-00023K-Gn
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2009 09:01:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5Jwy-00021V-9V
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:01:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5Jwp-0001yZ-7x
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:01:28 -0500
Received: from [199.232.76.173] (port=37931 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5Jwm-0001y4-Q3
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:01:22 -0500
Received: from mail3-relais-sop.national.inria.fr ([192.134.164.104]:43109)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1N5Jwl-0004Dp-GH
	for grub-devel@gnu.org; Tue, 03 Nov 2009 09:01:20 -0500
X-IronPort-AV: E=Sophos;i="4.44,674,1249250400"; d="scan'208";a="37469549"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail3-relais-sop.national.inria.fr with ESMTP/TLS/AES256-SHA;
	03 Nov 2009 15:01:17 +0100
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1N5Jwj-0008HT-6N
	for grub-devel@gnu.org; Tue, 03 Nov 2009 15:01:17 +0100
Date: Tue, 3 Nov 2009 15:01:17 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091103140117.GN4721@const.bordeaux.inria.fr>
References: <20091102193605.GN4515@const.famille.thibault.fr>
	<20091102210200.GA12763@thorin> <4AF031C9.3030700@zetam.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="DocE+STaALJfprDB"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4AF031C9.3030700@zetam.org>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH,HURD] Fix GNU/Hurd menu entry generation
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
X-List-Received-Date: Tue, 03 Nov 2009 14:01:33 -0000


--DocE+STaALJfprDB
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Yves Blusseau, le Tue 03 Nov 2009 14:36:09 +0100, a écrit :
> is it normal that hurd entry match ANY OS because you left the wildcard 
> in the hurd case:

Ugh, no, I was misguided by the hurd tag indeed, here is a patch.

Samuel

--DocE+STaALJfprDB
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: attachment; filename=patch
Content-Transfer-Encoding: 8bit

2009-11-03  Samuel Thibault  <samuel.thibault@ens-lyon.org>

	* util/grub.d/30_os-prober.in: Restore default behavior for unsupported
	OSes.

Index: util/grub.d/30_os-prober.in
===================================================================
--- util/grub.d/30_os-prober.in	(révision 2680)
+++ util/grub.d/30_os-prober.in	(copie de travail)
@@ -158,7 +158,7 @@
 }
 EOF
     ;;
-    hurd|*)
+    hurd)
       cat << EOF
 menuentry "${LONGNAME} (on ${DEVICE})" {
 EOF
@@ -182,5 +182,8 @@
 }
 EOF
     ;;
+    *)
+      echo "  ${LONGNAME} is not yet supported by grub-mkconfig." >&2
+    ;;
   esac
 done

--DocE+STaALJfprDB--


