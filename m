Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549796;
	b=qPYSn0kU/aHd2EctsQ6KEylptN8CiGDH8/5zgX8A3cSKHjgtje78iN5hifa5i/t1Z9Cf
	 Idsq2kiKuqq/nfpVnOr79ckLkyxn1hSXsyluppxKFsyfvfeP4/Ew7hIOShz6RiKl4EKA9
	 BPEjBa6jRSQ081EYmtBkwBpNiffI9SqY6hdYGe/neG7lWLwuyRL5o6LHqPRjskhn2tbq6
	 j6CUcvdXUssuZoLDDcQSqQTdJ+2OKdACWjEb6UfhwYOeng2KyzRvYIU2UZrRq/kRobL56
	 j8P45Vn1BCdKD16KTREUGnxhlagbmWTd8P5Rz+3wpH5rloxh9jIZCm6srxmcwBxM5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549796;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tnvgmcDjER3P4IaGwfQBZzG8KDhvB5knsY2bxxW3xoI=;
	b=xXOPpDS78/WyvfXGNji4PrAVzEhVXW2nPUCQhP46PC17s0L5BgcU/V9HKvxcPNN3QwBQ
	 qkmUh4DTeirbw6irh5IiusyQX1ThT3/F0cFI3D/xzIF9wkCP9NBb9Hta1s2N65zFIpcJF
	 6JB5j77FcqlE1ECMho45YGGvf0tOYayoGOl4ie0oouj+xII5eeiU3R6Ix7Np26v9BsCVy
	 OAxNUdhVsyTIz1BV67G0o2bSO+SoHCWgJO8zcEa+UHnQ8LtnE2Sj9LkLEvGUecFgUASXu
	 USjaFkubX2F/JLZTqHKBDz+QsiuSQO8HWNj7WI+5opSWZeToFEZF12kPsJW68zrmAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6C5606A330;
	Tue, 29 Dec 2026 13:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6C5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1e217b24038911f29a56ed5b684f684d-20261229
X-CTIC-Tags:
	HR_CC_CHARSET, HR_CC_CHARSET_NUM, HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME
	HR_CC_NO_NAME, HR_CHARSET, HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_SJ_LANG
	HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN
	HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED
	SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:65736c84-5204-4c32-bc26-110dc1e78cb3,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:65736c84-5204-4c32-bc26-110dc1e78cb3,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:64afac1c06ba3f7071560090d0e16590,BulkI
	D:261229210948BNB9Z2X6,BulkQuantity:0,SF:17|19|38|66|78|102|127|136|153|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2|1,URL:0,File:nil,RT:nil,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_IBB
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1e217b24038911f29a56ed5b684f684d-20261229
X-User: liwang@kylinos.cn
Received: from computer.. [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1426875383; Tue, 29 Dec 2026 21:09:45 +0800
From: Li Wang <liwang@kylinos.cn>
To: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	virtio-fs@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>
Subject: [PATCH] virtiofs: Do not verify response for no-reply requests
Date: Tue, 29 Dec 2026 21:09:18 +0800
Message-Id: <20261229130918.60906-1-liwang@kylinos.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: virtio-fs@lists.linux.dev
List-Id: <virtio-fs.lists.linux.dev>
List-Post: <mailto:virtio-fs@lists.linux.dev>
List-Help: <mailto:virtio-fs+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

FUSE requests that do not set FR_ISREPLY never map fuse_out_header or
reply payload into the virtqueue in virtio_fs_enqueue_req().  For example,
the FORGET requests sent by fuse_force_forget() complete with a used
length of 0, and req->out.h.len is initialized to 0.

virtio_fs_requests_done_work() currently runs virtio_fs_verify_response()
on every completed request, so these no-reply FORGET requests trigger
"virtio-fs: response too short (0)" and are marked -EIO.

Skip virtio_fs_verify_response() when FR_ISREPLY is not set.

Fixes: 68b69fa0edb2 ("virtiofs: add FUSE protocol validation")
Signed-off-by: Li Wang <liwang@kylinos.cn>
---
Reproduction: in a virtiofs mount, create a directory with a few hundred 
files, then write 2 to /proc/sys/vm/drop_caches so the dentries are gone. 
After that, run concurrent stat() and readdir() on that directory: LOOKUP 
and READDIRPLUS overlap, d_alloc_trylock() fails with -EWOULDBLOCK, and 
fuse_force_forget() sends a no-reply FUSE_FORGET. dmesg then shows 
virtio-fs: response too short (0).

 fs/fuse/virtio_fs.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index d247a02cdca9..253bc1206dbc 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -885,9 +885,11 @@ static void virtio_fs_requests_done_work(struct work_struct *work)
 		virtqueue_disable_cb(vq);
 
 		while ((req = virtqueue_get_buf(vq, &len)) != NULL) {
-			if (!virtio_fs_verify_response(req, len)) {
-				req->out.h.error = -EIO;
-				req->out.h.len = sizeof(struct fuse_out_header);
+			if (test_bit(FR_ISREPLY, &req->flags)) {
+				if (!virtio_fs_verify_response(req, len)) {
+					req->out.h.error = -EIO;
+					req->out.h.len = sizeof(struct fuse_out_header);
+				}
 			}
 			spin_lock(&fpq->lock);
 			list_move_tail(&req->list, &reqs);
-- 
2.34.1

